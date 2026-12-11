import { GrowthStage } from '../common/GrowthModel';
import { PlantCharacters } from '../components/PlantCharacters';

/**
 * 植物角色选择器 - 展示10组不同的植物角色
 */
@Entry
@Component
struct PlantSelector {
  @State selectedSet: number = 1;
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

  private getPlantName(set: number): string {
    const names = [
      '向日葵家族', '玫瑰家族', '竹子家族', '仙人掌家族',
      '蘑菇家族', '百合花家族', '捕蝇草家族', '多肉植物家族',
      '鸢尾花家族', '樱花家族'
    ];
    return names[set - 1] || '未知植物';
  }

  private getPlantDescription(set: number): string {
    const descriptions = [
      '向日葵家族：阳光的追随者，从种子到太阳神的进化之路',
      '玫瑰家族：美丽的战士，从花苞到玫瑰骑士的华丽变身',
      '竹子家族：坚韧的守护者，从竹笋到竹之神的挺拔成长',
      '仙人掌家族：沙漠的勇士，从小球到仙人掌战士的坚强进化',
      '蘑菇家族：神秘的法师，从孢子到蘑菇神的魔法之路',
      '百合花家族：优雅的骑士，从花苞到百合圣骑士的高贵进化',
      '捕蝇草家族：凶猛的猎手，从种子到捕猎王的恐怖进化',
      '多肉植物家族：可爱的收藏家，从小球到多肉女王的萌化之路',
      '鸢尾花家族：智慧的使者，从花苞到鸢尾女神的优雅进化',
      '樱花家族：浪漫的武士，从花苞到樱花神的绚烂进化'
    ];
    return descriptions[set - 1] || '神秘的植物家族';
  }

  @Builder
  characterPreview() {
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

      PlantCharacters({
        stage: this.selectedStage,
        bodyAngle: this.bodyAngle,
        scaleValue: this.charScale,
        characterSet: this.selectedSet,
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
  }

  build() {
    Column() {
      Text('植物养成记 - 角色选择')
        .fontSize(24)
        .fontColor('#FFFFFF')
        .fontWeight(FontWeight.Bold)
        .margin({ top: 20, bottom: 16 })

      // 角色预览
      this.characterPreview()

      // 植物家族选择
      Flex({ wrap: FlexWrap.Wrap, justifyContent: FlexAlign.Center }) {
        ForEach(Array.from({ length: 10 }, (_, i) => i + 1), (set: number) => {
          Button(this.getPlantName(set))
            .fontSize(11)
            .fontColor(this.selectedSet === set ? '#07130C' : '#C8D8CC')
            .backgroundColor(this.selectedSet === set ? '#4CAF50' : '#1B2A21')
            .height(28)
            .margin({ left: 4, right: 4, bottom: 6 })
            .onClick(() => {
              this.selectedSet = set;
            })
        })
      }
      .width('96%')
      .margin({ bottom: 12 })

      // 阶段选择
      Flex({ wrap: FlexWrap.Wrap, justifyContent: FlexAlign.Center }) {
        ForEach(['种子', '幼苗', '成熟', '黄金体', '幻化成人'], (name: string, index: number) => {
          Button(name)
            .fontSize(10)
            .fontColor(this.selectedStage === index ? '#07130C' : '#C8D8CC')
            .backgroundColor(this.selectedStage === index ? '#FF9800' : '#1B2A21')
            .height(26)
            .margin({ left: 4, right: 4, bottom: 4 })
            .onClick(() => {
              this.selectedStage = index;
            })
        })
      }
      .width('96%')
      .margin({ bottom: 16 })

      // 植物描述
      Text(this.getPlantDescription(this.selectedSet))
        .fontSize(12)
        .fontColor('#C8D8CC')
        .textAlign(TextAlign.Center)
        .width('96%')
        .margin({ bottom: 16 })
        .padding(12)
        .backgroundColor('#1A2A1F')
        .borderRadius(8)

      // 使用说明
      Text('点击角色可以查看动画效果')
        .fontSize(11)
        .fontColor('#7A8A7F')
        .textAlign(TextAlign.Center)
        .width('96%')
        .margin({ bottom: 20 })
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#0C0F0D')
    .alignItems(HorizontalAlign.Center)
  }
}