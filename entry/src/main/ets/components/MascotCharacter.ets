import { GrowthStage } from '../common/GrowthModel';

/**
 * 韭菜养成记卡通形象
 * 五个进化阶段各一张位图，透明背景，深色表盘上直接叠加。
 */
@Component
export struct MascotCharacter {
  @Prop stage: GrowthStage = GrowthStage.MOTE;
  @Prop bodyAngle: number = 0;
  @Prop scaleValue: number = 1;

  onTap: () => void = () => {
  };

  private getImage(): Resource {
    if (this.stage === GrowthStage.SHARD) {
      return $r('app.media.lumi_shard');
    }
    if (this.stage === GrowthStage.BEAST) {
      return $r('app.media.lumi_beast');
    }
    if (this.stage === GrowthStage.WING) {
      return $r('app.media.lumi_wing');
    }
    if (this.stage === GrowthStage.LUMINARY) {
      return $r('app.media.startIcon');
    }
    return $r('app.media.lumi_mote');
  }

  build() {
    Image(this.getImage())
      .width('100%')
      .height('100%')
      .objectFit(ImageFit.Contain)
      .rotate({ angle: this.bodyAngle })
      .scale({ x: this.scaleValue, y: this.scaleValue })
      .draggable(false)
      .onClick(() => {
        this.onTap();
      })
  }
}
