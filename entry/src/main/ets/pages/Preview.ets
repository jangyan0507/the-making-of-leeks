import { GrowthStage, STAGE_CONFIG, StageConfig, getStageBySteps, getStageProgress, getStageVoice } from '../common/GrowthModel';
import { MascotCharacter } from '../components/MascotCharacter';

/**
 * 形态预览页：方便在手机上查看五个阶段的卡通形象和表盘排版。
 */
@Entry
@Component
struct Preview {
  @State selectedStage: GrowthStage = GrowthStage.MOTE;
  @State timeText: string = '--:--';
  @State dateText: string = '';
  @State bodyAngle: number = 0;
  @State charScale: number = 1;
  @State showBubble: boolean = false;
  @State message: string = '';

  private bounceTimer: number = -1;
  private bubbleTimer: number = -1;
  private clockTimer: number = -1;

  aboutToAppear(): void {
    this.updateClock();
    this.clockTimer = setInterval(() => {
      this.updateClock();
    }, 1000);
  }

  aboutToDisappear(): void {
    if (this.clockTimer !== -1) {
      clearInterval(this.clockTimer);
    }
    if (this.bounceTimer !== -1) {
      clearTimeout(this.bounceTimer);
    }
    if (this.bubbleTimer !== -1) {
      clearTimeout(this.bubbleTimer);
    }
  }

  private updateClock(): void {
    const now: Date = new Date();
    const hours: string = String(now.getHours()).padStart(2, '0');
    const minutes: string = String(now.getMinutes()).padStart(2, '0');
    this.timeText = `${hours}:${minutes}`;

    const month: string = String(now.getMonth() + 1).padStart(2, '0');
    const day: string = String(now.getDate()).padStart(2, '0');
    const weekdays: string[] = ['日', '一', '二', '三', '四', '五', '六'];
    this.dateText = `${month}-${day} 周${weekdays[now.getDay()]}`;
  }

  private selectStage(index: number): void {
    this.selectedStage = getStageBySteps(STAGE_CONFIG[index].steps);
    this.showBubble = false;
  }

  private onCharacterTap(): void {
    // 点击只弹出台词，人物不播放动画
    if (this.bubbleTimer !== -1) {
      clearTimeout(this.bubbleTimer);
    }
    this.message = getStageVoice(this.selectedStage);
    this.showBubble = true;
    this.bubbleTimer = setTimeout(() => {
      this.showBubble = false;
      this.bubbleTimer = -1;
    }, 2400);
  }

  @Builder
  watchFace() {
    Stack() {
      Circle()
        .width('100%')
        .height('100%')
        .fill('#000000')

      Column() {
        Text(this.dateText)
          .fontSize(12)
          .fontColor('#8FA596')

        Text(this.timeText)
          .fontSize(52)
          .fontColor('#F5FFF7')
          .fontWeight(FontWeight.Bold)
          .letterSpacing(1)
          .margin({ top: -2 })

        Stack() {
          MascotCharacter({
            stage: this.selectedStage,
            bodyAngle: this.bodyAngle,
            scaleValue: this.charScale,
            onTap: () => {
              this.onCharacterTap();
            }
          })
            .scale({ x: 1.55, y: 1.55 })
        }
        .width(160)
        .height(160)
        .margin({ top: -4 })

        Row() {
          Text(STAGE_CONFIG[this.selectedStage].name)
            .fontSize(15)
            .fontColor(STAGE_CONFIG[this.selectedStage].color)
            .fontWeight(FontWeight.Bold)
          Text('  ·  ')
            .fontSize(12)
            .fontColor('#5F6F64')
          Text(`${STAGE_CONFIG[this.selectedStage].steps} 步`)
            .fontSize(15)
            .fontColor('#D8E6DC')
        }

        Stack() {
          Rect()
            .width(150)
            .height(4)
            .fill('#22332A')
            .radius(2)
          Rect()
            .width(150 * getStageProgress(STAGE_CONFIG[this.selectedStage].steps, this.selectedStage))
            .height(4)
            .fill(STAGE_CONFIG[this.selectedStage].color)
            .radius(2)
        }
        .width(150)
        .height(4)
        .margin({ top: 6 })

        Text(this.showBubble ? this.message : '点击韭菜试试看')
          .fontSize(11)
          .fontColor(this.showBubble ? '#CFF7DA' : '#6F8578')
          .maxLines(2)
          .lineHeight(14)
          .textOverflow({ overflow: TextOverflow.Ellipsis })
          .width(170)
          .textAlign(TextAlign.Center)
          .margin({ top: 6 })
      }
      .width('100%')
      .height('100%')
      .justifyContent(FlexAlign.Center)
      .alignItems(HorizontalAlign.Center)
    }
    .width(340)
    .height(340)
    .borderRadius(170)
    .clip(true)
  }

  build() {
    Column() {
      Text('韭菜养成记 · 形态预览')
        .fontSize(20)
        .fontColor('#FFFFFF')
        .fontWeight(FontWeight.Bold)
        .margin({ top: 16, bottom: 8 })

      Flex({ wrap: FlexWrap.Wrap, justifyContent: FlexAlign.Center }) {
        ForEach(STAGE_CONFIG, (item: StageConfig, index: number) => {
          Button(item.name)
            .fontSize(11)
            .fontColor(getStageBySteps(item.steps) === this.selectedStage ? '#07130C' : '#C8D8CC')
            .backgroundColor(getStageBySteps(item.steps) === this.selectedStage ? item.color : '#1B2A21')
            .height(30)
            .margin({ left: 4, right: 4, bottom: 6 })
            .onClick(() => {
              this.selectStage(index);
            })
        }, (item: StageConfig) => item.name)
      }
      .width('96%')
      .margin({ bottom: 8 })

      this.watchFace()
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#0C0F0D')
    .alignItems(HorizontalAlign.Center)
  }
}
