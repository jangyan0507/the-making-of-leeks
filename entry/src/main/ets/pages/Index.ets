import { abilityAccessCtrl, common, Permissions } from '@kit.AbilityKit';
import { preferences } from '@kit.ArkData';
import sensor from '@ohos.sensor';

import {
  GrowthStage,
  STAGE_CONFIG,
  getStageBySteps,
  getStageProgress,
  getStepsToNext,
  getStageVoice,
  getTodayKey
} from '../common/GrowthModel';
import { MascotCharacter } from '../components/MascotCharacter';

const PREF_NAME: string = 'leek_watchface';
const KEY_DATE: string = 'lastDate';
const KEY_STEPS: string = 'todaySteps';
const KEY_STAGE: string = 'stage';

@Entry
@Component
struct Index {
  @State todaySteps: number = 0;
  @State stage: GrowthStage = GrowthStage.MOTE;
  @State progress: number = 0;
  @State stepsToNext: number = STAGE_CONFIG[1].steps;

  @State timeText: string = '--:--';
  @State bodyAngle: number = 0;
  @State charScale: number = 1;

  @State showBubble: boolean = false;
  @State bubbleText: string = '';

  private pref: preferences.Preferences | null = null;
  private dayKey: string = '';
  private lastRaw: number = -1;
  private rawOffset: number = 0;
  private rawInitialized: boolean = false;
  private lastSaveAt: number = 0;
  private permissionChecked: boolean = false;
  private sensorRegistered: boolean = false;
  private sensorReady: boolean = false;

  private clockTimer: number = -1;
  private bubbleTimer: number = -1;
  private bounceTimer: number = -1;
  private tickCount: number = 0;

  async aboutToAppear(): Promise<void> {
    this.updateClock();
    this.startClock();

    await this.initPrefs();
    await this.ensureMotionPermission();
  }

  onPageShow(): void {
    this.updateClock();
    this.checkDayChange();
    this.startClock();
    if (this.permissionChecked) {
      this.startSensor();
    }
  }

  onPageHide(): void {
    this.persistNow();
    this.stopSensor();
    this.stopClock();
  }

  aboutToDisappear(): void {
    this.persistNow();
    this.stopSensor();
    this.stopClock();
    if (this.bubbleTimer !== -1) {
      clearTimeout(this.bubbleTimer);
    }
    if (this.bounceTimer !== -1) {
      clearTimeout(this.bounceTimer);
    }
  }

  // -------------------- 数据持久化 --------------------

  private async initPrefs(): Promise<void> {
    try {
      const context = this.getUIContext().getHostContext() as common.UIAbilityContext;
      this.pref = await preferences.getPreferences(context, PREF_NAME);

      const today: string = getTodayKey();
      this.dayKey = today;
      const lastDate: string = await this.pref.get(KEY_DATE, '') as string;
      const savedSteps: number = await this.pref.get(KEY_STEPS, 0) as number;

      let isNewDay: boolean = false;
      if (lastDate === today) {
        this.todaySteps = savedSteps > 0 ? Math.floor(savedSteps) : 0;
      } else {
        // 跨天（或首次启动）：步数清零，阶段回到种子。
        this.todaySteps = 0;
        isNewDay = lastDate !== '';
        await this.pref.put(KEY_DATE, today);
        await this.pref.put(KEY_STEPS, 0);
        await this.pref.put(KEY_STAGE, GrowthStage.MOTE);
        await this.pref.flush();
      }

      this.stage = getStageBySteps(this.todaySteps);
      this.refreshProgress();

      if (isNewDay) {
        this.showBubbleMessage('新的一天，阳光重新照耀啦', 2600);
      }
    } catch (err) {
      console.error('Preferences 初始化失败: ' + JSON.stringify(err));
    }
  }

  private async persistNow(): Promise<void> {
    if (!this.pref) {
      return;
    }
    try {
      await this.pref.put(KEY_DATE, this.dayKey);
      await this.pref.put(KEY_STEPS, this.todaySteps);
      await this.pref.put(KEY_STAGE, this.stage);
      await this.pref.flush();
      this.lastSaveAt = Date.now();
    } catch (err) {
      console.error('保存步数失败: ' + JSON.stringify(err));
    }
  }

  private maybePersist(): void {
    const now: number = Date.now();
    if (now - this.lastSaveAt >= 4000) {
      this.persistNow();
    }
  }

  // -------------------- 步数与成长阶段 --------------------

  private async ensureMotionPermission(): Promise<void> {
    if (this.permissionChecked) {
      return;
    }
    try {
      const context = this.getUIContext().getHostContext() as common.UIAbilityContext;
      const manager: abilityAccessCtrl.AtManager = abilityAccessCtrl.createAtManager();
      const permissions: Permissions[] = ['ohos.permission.ACTIVITY_MOTION'];
      const result = await manager.requestPermissionsFromUser(context, permissions);
      const granted: boolean = result.authResults.length > 0 && result.authResults[0] === 0;
      this.permissionChecked = true;
      if (granted) {
        this.startSensor();
      } else {
        this.sensorReady = false;
        this.showBubbleMessage('请允许运动权限，才能读取步数哦', 3200);
      }
    } catch (err) {
      console.error('申请运动权限失败: ' + JSON.stringify(err));
      this.permissionChecked = true;
      // 部分设备可能在安装时已授权，这里再尝试一次。
      this.startSensor();
    }
  }

  private startSensor(): void {
    if (this.sensorRegistered) {
      return;
    }
    try {
      sensor.on(sensor.SensorId.PEDOMETER, (data: sensor.PedometerResponse) => {
        this.handlePedometer(data.steps);
      }, { interval: 1000000000 });
      this.sensorRegistered = true;
      this.sensorReady = true;
      this.rawInitialized = false;
      this.lastRaw = -1;
    } catch (err) {
      this.sensorRegistered = false;
      this.sensorReady = false;
      console.error('步数传感器启动失败: ' + JSON.stringify(err));
    }
  }

  private stopSensor(): void {
    if (!this.sensorRegistered) {
      return;
    }
    try {
      sensor.off(sensor.SensorId.PEDOMETER);
    } catch (err) {
      console.error('步数传感器关闭失败: ' + JSON.stringify(err));
    }
    this.sensorRegistered = false;
    this.rawInitialized = false;
    this.lastRaw = -1;
  }

  /**
   * 传感器上报的 steps 通常是「从开机/启用传感器开始累计」的原始值。
   * 这里用偏移量换算成「今日步数」：
   * - 首次收到数据时，让当前显示值保持不变，后续增量累加；
   * - 原始值变小时（重启或重新订阅），保留今日已走步数继续累加；
   * - 跨天时清零并重新建立基线。
   */
  private handlePedometer(rawSteps: number): void {
    this.checkDayChange();

    const raw: number = Math.max(0, Math.floor(rawSteps));
    if (!this.rawInitialized) {
      this.rawOffset = this.todaySteps - raw;
      this.rawInitialized = true;
    } else if (raw < this.lastRaw) {
      this.rawOffset = this.todaySteps - raw;
    }
    this.lastRaw = raw;

    const steps: number = Math.max(0, raw + this.rawOffset);
    this.applySteps(steps);
  }

  private applySteps(steps: number): void {
    const value: number = Math.max(0, Math.floor(steps));
    const oldStage: GrowthStage = this.stage;
    const newStage: GrowthStage = getStageBySteps(value);

    if (value === this.todaySteps && newStage === oldStage) {
      return;
    }

    this.todaySteps = value;
    this.stage = newStage;
    this.refreshProgress();

    if (newStage > oldStage) {
      this.showBubbleMessage(`升级啦！${STAGE_CONFIG[newStage].name} · ${STAGE_CONFIG[newStage].subtitle}`, 2600);
      this.persistNow();
    } else {
      this.maybePersist();
    }
  }

  private refreshProgress(): void {
    this.progress = getStageProgress(this.todaySteps, this.stage);
    this.stepsToNext = getStepsToNext(this.todaySteps, this.stage);
  }

  private checkDayChange(): void {
    const today: string = getTodayKey();
    if (this.dayKey !== '' && this.dayKey !== today) {
      this.dayKey = today;
      this.todaySteps = 0;
      this.stage = GrowthStage.MOTE;
      this.rawInitialized = false;
      this.lastRaw = -1;
      this.refreshProgress();
      this.persistNow();
      this.showBubbleMessage('新的一天，重新开始成长吧', 2600);
    }
  }

  // -------------------- 时间、电量与动画 --------------------

  private startClock(): void {
    if (this.clockTimer !== -1) {
      return;
    }
    this.clockTimer = setInterval(() => {
      this.updateClock();
      this.checkDayChange();
      this.tickCount++;
    }, 1000);
  }

  private stopClock(): void {
    if (this.clockTimer !== -1) {
      clearInterval(this.clockTimer);
      this.clockTimer = -1;
    }
  }

  private updateClock(): void {
    const now: Date = new Date();
    const hours: string = String(now.getHours()).padStart(2, '0');
    const minutes: string = String(now.getMinutes()).padStart(2, '0');
    this.timeText = `${hours}:${minutes}`;
  }



  private showBubbleMessage(text: string, duration: number): void {
    if (this.bubbleTimer !== -1) {
      clearTimeout(this.bubbleTimer);
    }
    this.bubbleText = text;
    this.showBubble = true;
    this.bubbleTimer = setTimeout(() => {
      this.showBubble = false;
      this.bubbleTimer = -1;
    }, duration);
  }

  private onMascotTap(): void {
    // 点击只弹出台词，人物不播放动画
    this.showBubbleMessage(this.getClickMessage(), 2600);
  }

  private getClickMessage(): string {
    return getStageVoice(this.stage);
  }

  private getHintText(): string {
    if (!this.sensorReady && this.permissionChecked) {
      return '开启运动权限，才能读取步数哦';
    }
    if (this.stage >= GrowthStage.LUMINARY) {
      return '已加冕为韭菜皇帝 👑';
    }
    if (this.stepsToNext > 0) {
      return `再走 ${this.stepsToNext} 步进化为${STAGE_CONFIG[this.stage + 1].name}`;
    }
    return '继续走走，保持状态';
  }

  build() {
    Stack() {
      // 表盘底色与装饰
      Circle()
        .width(233)
        .height(233)
        .fill('#0A1410')
      
      // 内圈装饰
      Circle()
        .width(220)
        .height(220)
        .fillOpacity(0)
        .stroke('#1A2A1F')
        .strokeWidth(1)
      
      // 中心光晕效果
      Circle()
        .width(180)
        .height(180)
        .fill('#0F1F15')
        .opacity(0.7)

      Column() {
        // 时间（只显示时分，无日期）；布局顶部对齐，位置固定
        Text(this.timeText)
          .fontSize(22)
          .fontColor('#F5FFF7')
          .fontWeight(FontWeight.Bold)
          .letterSpacing(1)
          .shadow({
            radius: 6,
            color: '#7FE9FF55',
            offsetX: 0,
            offsetY: 0
          })
          .margin({ top: 16 })

        MascotCharacter({
          stage: this.stage,
          bodyAngle: this.bodyAngle,
          scaleValue: this.charScale,
          onTap: () => {
            this.onMascotTap();
          }
        })
          .width(100)
          .height(100)
          .margin({ top: 2 })

        Row() {
          Text(STAGE_CONFIG[this.stage].name)
            .fontSize(13)
            .fontColor(STAGE_CONFIG[this.stage].color)
            .fontWeight(FontWeight.Bold)
          Text('  ·  ')
            .fontSize(10)
            .fontColor('#5F6F64')
          Text(`${this.todaySteps} 步`)
            .fontSize(13)
            .fontColor('#D8E6DC')
        }
        .margin({ top: 6 })

        Stack() {
          // 进度条背景
          Rect()
            .width(150)
            .height(6)
            .fill('#1A2A1F')
            .radius(3)
          // 进度条前景
          Rect()
            .width(150 * this.progress)
            .height(6)
            .fill(STAGE_CONFIG[this.stage].color)
            .radius(3)
            .shadow({
              radius: 8,
              color: STAGE_CONFIG[this.stage].color,
              offsetX: 0,
              offsetY: 0
            })
        }
        .width(150)
        .height(6)
        .margin({ top: 5 })

        Text(this.showBubble ? this.bubbleText : this.getHintText())
          .fontSize(10)
          .fontColor(this.showBubble ? '#CFF7DA' : '#7A8A7F')
          .maxLines(2)
          .lineHeight(13)
          .textOverflow({ overflow: TextOverflow.Ellipsis })
          .width(158)
          .textAlign(TextAlign.Center)
          .margin({ top: 5 })
          .fontWeight(FontWeight.Medium)
      }
      .width('100%')
      .height('100%')
      .justifyContent(FlexAlign.Start)
      .alignItems(HorizontalAlign.Center)
      .padding({ top: 1 })
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#000000')
  }
}
