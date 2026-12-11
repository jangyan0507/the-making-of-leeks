import { GrowthStage } from '../common/GrowthModel';
import { CartoonCharacter } from '../components/CartoonCharacter';

/**
 * 角色演示页面：展示五个成长阶段的韭菜角色
 */
@Entry
@Component
struct CharacterDemo {
  @State selectedStage: GrowthStage = GrowthStage.MOTE;
  @State bodyAngle: number = 0;
  @State charScale: number = 1;

  private bounceTimer: number = -1;

  aboutToDisappear(): void {
    if (this.bounceTimer !== -1) {
      clearTimeout(this.bounceTimer);
    }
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
  }

  build() {
    Column() {
      Text('韭菜养成记 - 角色展示')
        .fontSize(24)
        .fontColor('#FFFFFF')
        .fontWeight(FontWeight.Bold)
        .margin({ top: 20, bottom: 16 })

      // 角色展示区域
      Stack() {
        Circle()
          .width(200)
          .height(200)
          .fill('#0A1410')
        
        Circle()
          .width(190)
          .height(190)
          .fillOpacity(0)
          .stroke('#1A2A1F')
          .strokeWidth(1)

        CartoonCharacter({
          stage: this.selectedStage,
          bodyAngle: this.bodyAngle,
          scaleValue: this.charScale,
          onTap: () => {
            this.onCharacterTap();
          }
        })
          .width(160)
          .height(160)
      }
      .width(200)
      .height(200)
      .margin({ bottom: 20 })

      // 阶段选择按钮
      Flex({ wrap: FlexWrap.Wrap, justifyContent: FlexAlign.Center }) {
        ForEach([
          { stage: GrowthStage.MOTE, name: '种子', color: '#8B4513' },
          { stage: GrowthStage.SHARD, name: '幼苗', color: '#90EE90' },
          { stage: GrowthStage.BEAST, name: '成熟', color: '#228B22' },
          { stage: GrowthStage.WING, name: '黄金体', color: '#FFD700' },
          { stage: GrowthStage.LUMINARY, name: '幻化成人', color: '#FFD54F' }
        ], (item) => {
          Button(item.name)
            .fontSize(12)
            .fontColor(this.selectedStage === item.stage ? '#07130C' : '#C8D8CC')
            .backgroundColor(this.selectedStage === item.stage ? item.color : '#1B2A21')
            .height(32)
            .margin({ left: 6, right: 6, bottom: 8 })
            .onClick(() => {
              this.selectedStage = item.stage;
            })
        })
      }
      .width('96%')
      .margin({ bottom: 16 })

      // 阶段描述
      Text([
        '种子：刚刚发芽的小韭菜，需要阳光和水分',
        '幼苗：嫩绿的韭菜苗，开始茁壮成长',
        '成熟：茁壮成长的韭菜，充满活力',
        '黄金体：金光闪闪的韭菜王，闪闪发光',
        '幻化成人：进化成韭菜精灵，与你同行'
      ][this.selectedStage])
        .fontSize(14)
        .fontColor('#C8D8CC')
        .textAlign(TextAlign.Center)
        .width('96%')
        .margin({ bottom: 16 })
        .padding(12)
        .backgroundColor('#1A2A1F')
        .borderRadius(8)
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#0C0F0D')
    .alignItems(HorizontalAlign.Center)
  }
}