import { GrowthStage, STAGE_CONFIG, getStageBySteps, getStageProgress } from '../common/GrowthModel';
import { CartoonCharacter } from '../components/CartoonCharacter';

/**
 * Web预览页面：用于在网页上展示表盘效果
 */
@Entry
@Component
struct WebPreview {
  @State selectedStage: GrowthStage = GrowthStage.MOTE;
  @State timeText: string = '--:--';
  @State bodyAngle: number = 0;
  @State charScale: number = 1;
  @State showBubble: boolean = false;
  @State message: string = '';
  @State steps: number = 0;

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
  }

  private selectStage(index: number): void {
    this.steps = STAGE_CONFIG[index].steps;
    this.selectedStage = getStageBySteps(this.steps);
    this.showBubble = false;
  }

  private incrementSteps(): void {
    this.steps += 500;
    if (this.steps > 15000) {
      this.steps = 0;
    }
    this.selectedStage = getStageBySteps(this.steps);
    this.showBubble = false;
  }

  private onCharacterTap(): void {
    if (this.bounceTimer !== -1) {
      clearTimeout(this.bounceTimer);
    }
    this.getUIContext().animateTo({ duration: 90, curve: Curve.EaseOut }, () => {
      this.charScale = 1.12;
      this.bodyAngle = 7;
    });
    this.bounceTimer = setTimeout(() => {
      this.getUIContext().animateTo({ duration: 420, curve: Curve.EaseOut }, () => {
        this.charScale = 1;
        this.bodyAngle = 0;
      });
      this.bounceTimer = -1;
    }, 110);

    if (this.bubbleTimer !== -1) {
      clearTimeout(this.bubbleTimer);
    }
    this.message = STAGE_CONFIG[this.selectedStage].subtitle;
    this.showBubble = true;
    this.bubbleTimer = setTimeout(() => {
      this.showBubble = false;
      this.bubbleTimer = -1;
    }, 2400);
  }

  @Builder
  watchFace() {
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
        CartoonCharacter({
          stage: this.selectedStage,
          bodyAngle: this.bodyAngle,
          scaleValue: this.charScale,
          onTap: () => {
            this.onCharacterTap();
          }
        })
          .width(140)
          .height(140)

        Row() {
          Text(STAGE_CONFIG[this.selectedStage].name)
            .fontSize(14)
            .fontColor(STAGE_CONFIG[this.selectedStage].color)
            .fontWeight(FontWeight.Bold)
          Text('  ·  ')
            .fontSize(11)
            .fontColor('#5F6F64')
          Text(`${this.steps} 步`)
            .fontSize(14)
            .fontColor('#D8E6DC')
        }
        .margin({ top: 10 })

        Stack() {
          // 进度条背景
          Rect()
            .width(160)
            .height(6)
            .fill('#1A2A1F')
            .radius(3)
          // 进度条前景
          Rect()
            .width(160 * getStageProgress(this.steps, this.selectedStage))
            .height(6)
            .fill(STAGE_CONFIG[this.selectedStage].color)
            .radius(3)
            .shadow({
              radius: 8,
              color: STAGE_CONFIG[this.selectedStage].color,
              offsetX: 0,
              offsetY: 0
            })
        }
        .width(160)
        .height(6)
        .margin({ top: 8 })

        Text(this.showBubble ? this.message : `再走 ${STAGE_CONFIG[this.selectedStage + 1]?.steps - this.steps || 0} 步进化`)
          .fontSize(11)
          .fontColor(this.showBubble ? '#CFF7DA' : '#7A8A7F')
          .maxLines(1)
          .textOverflow({ overflow: TextOverflow.Ellipsis })
          .width(180)
          .textAlign(TextAlign.Center)
          .margin({ top: 8 })
          .fontWeight(FontWeight.Medium)
      }
      .width('100%')
      .height('100%')
      .justifyContent(FlexAlign.Center)
      .alignItems(HorizontalAlign.Center)
    }
    .width(233)
    .height(233)
    .backgroundColor('#000000')
  }

  build() {
    Column() {
      Text('韭菜养成记 · 表盘预览')
        .fontSize(24)
        .fontColor('#FFFFFF')
        .fontWeight(FontWeight.Bold)
        .margin({ top: 20, bottom: 16 })

      Flex({ wrap: FlexWrap.Wrap, justifyContent: FlexAlign.Center }) {
        ForEach(STAGE_CONFIG, (item, index) => {
          Button(item.name)
            .fontSize(12)
            .fontColor(getStageBySteps(item.steps) === this.selectedStage ? '#07130C' : '#C8D8CC')
            .backgroundColor(getStageBySteps(item.steps) === this.selectedStage ? item.color : '#1B2A21')
            .height(32)
            .margin({ left: 6, right: 6, bottom: 8 })
            .onClick(() => {
              this.selectStage(index);
            })
        })
      }
      .width('96%')
      .margin({ bottom: 12 })

      Row() {
        Text('当前步数: ')
          .fontSize(14)
          .fontColor('#C8D8CC')
        Text(`${this.steps}`)
          .fontSize(16)
          .fontColor('#FFFFFF')
          .fontWeight(FontWeight.Bold)
      }
      .width('96%')
      .justifyContent(FlexAlign.SpaceBetween)
      .margin({ bottom: 8 })

      Button('增加 500 步')
        .fontSize(14)
        .fontColor('#FFFFFF')
        .backgroundColor('#2A4A3F')
        .height(40)
        .width('96%')
        .onClick(() => {
          this.incrementSteps();
        })
        .margin({ bottom: 16 })

      this.watchFace()
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#0C0F0D')
    .alignItems(HorizontalAlign.Center)
  }
}