import { GrowthStage } from '../common/GrowthModel';

/**
 * 韭菜角色组件 - 使用代码绘制的卡通形象
 * 五个成长阶段：种子 -> 幼苗 -> 成熟 -> 黄金体 -> 幻化成人
 */
@Component
export struct LeekCharacter {
  @Prop stage: GrowthStage = GrowthStage.MOTE;
  @Prop bodyAngle: number = 0;
  @Prop scaleValue: number = 1;

  onTap: () => void = () => {
  };

  build() {
    Stack() {
      // 根据不同阶段绘制不同的韭菜形象
      if (this.stage === GrowthStage.MOTE) {
        this.drawSeedStage()
      } else if (this.stage === GrowthStage.SHARD) {
        this.drawSeedlingStage()
      } else if (this.stage === GrowthStage.BEAST) {
        this.drawMatureStage()
      } else if (this.stage === GrowthStage.WING) {
        this.drawGoldenStage()
      } else {
        this.drawTranscendentStage()
      }
    }
    .width('100%')
    .height('100%')
    .rotate({ angle: this.bodyAngle })
    .scale({ x: this.scaleValue, y: this.scaleValue })
    .onClick(() => {
      this.onTap();
    })
  }

  @Builder
  drawSeedStage() {
    // 种子阶段 - 小圆点
    Circle()
      .width(40)
      .height(40)
      .fill('#8B4513')
      .shadow({
        radius: 4,
        color: 'rgba(139, 69, 19, 0.5)',
        offsetX: 2,
        offsetY: 2
      })
    
    // 添加微弱的光晕效果
    Circle()
      .width(50)
      .height(50)
      .fill('#7FE9FF')
      .opacity(0.2)
      .position({ x: -5, y: -5 })
  }

  @Builder
  drawSeedlingStage() {
    // 幼苗阶段 - 小韭菜形状
    Column() {
      // 韭菜叶子
      Path()
        .commands(`
          M 30,50
          Q 20,30 25,10
          Q 30,0 35,10
          Q 40,30 30,50
        `)
        .fill('#90EE90')
        .shadow({
          radius: 3,
          color: 'rgba(144, 238, 144, 0.4)',
          offsetX: 1,
          offsetY: 1
        })
      
      Path()
        .commands(`
          M 35,50
          Q 45,30 40,10
          Q 35,0 30,10
          Q 25,30 35,50
        `)
        .fill('#98FB98')
        .shadow({
          radius: 3,
          color: 'rgba(152, 251, 152, 0.4)',
          offsetX: 1,
          offsetY: 1
        })
      
      Path()
        .commands(`
          M 40,50
          Q 50,30 45,10
          Q 40,0 35,10
          Q 30,30 40,50
        `)
        .fill('#90EE90')
        .shadow({
          radius: 3,
          color: 'rgba(144, 238, 144, 0.4)',
          offsetX: 1,
          offsetY: 1
        })
      
      // 根部
      Rect()
        .width(8)
        .height(15)
        .fill('#8B4513')
        .position({ x: 21, y: 50 })
        .shadow({
          radius: 2,
          color: 'rgba(139, 69, 19, 0.4)',
          offsetX: 1,
          offsetY: 1
        })
    }
    .width(80)
    .height(80)
    .position({ x: -20, y: -20 })
    
    // 添加光晕效果
    Circle()
      .width(90)
      .height(90)
      .fill('#5FF0C8')
      .opacity(0.15)
      .position({ x: -25, y: -25 })
  }

  @Builder
  drawMatureStage() {
    // 成熟阶段 - 大韭菜形状
    Column() {
      // 韭菜叶子组
      Column() {
        Row() {
          Path()
            .commands(`
              M 20,40
              Q 10,20 15,0
              Q 20,-10 25,0
              Q 30,20 20,40
            `)
            .fill('#228B22')
            .shadow({
              radius: 3,
              color: 'rgba(34, 139, 34, 0.4)',
              offsetX: 1,
              offsetY: 1
            })
          
          Path()
            .commands(`
              M 25,40
              Q 35,20 30,0
              Q 25,-10 20,0
              Q 15,20 25,40
            `)
            .fill('#32CD32')
            .shadow({
              radius: 3,
              color: 'rgba(50, 205, 50, 0.4)',
              offsetX: 1,
              offsetY: 1
            })
          
          Path()
            .commands(`
              M 30,40
              Q 40,20 35,0
              Q 30,-10 25,0
              Q 20,20 30,40
            `)
            .fill('#228B22')
            .shadow({
              radius: 3,
              color: 'rgba(34, 139, 34, 0.4)',
              offsetX: 1,
              offsetY: 1
            })
          
          Path()
            .commands(`
              M 35,40
              Q 45,20 40,0
              Q 35,-10 30,0
              Q 25,20 35,40
            `)
            .fill('#32CD32')
            .shadow({
              radius: 3,
              color: 'rgba(50, 205, 50, 0.4)',
              offsetX: 1,
              offsetY: 1
            })
          
          Path()
            .commands(`
              M 40,40
              Q 50,20 45,0
              Q 40,-10 35,0
              Q 30,20 40,40
            `)
            .fill('#228B22')
            .shadow({
              radius: 3,
              color: 'rgba(34, 139, 34, 0.4)',
              offsetX: 1,
              offsetY: 1
            })
        }
        .width(70)
        .height(50)
        
        // 根部
        Rect()
          .width(12)
          .height(20)
          .fill('#8B4513')
          .position({ x: 29, y: 50 })
          .shadow({
            radius: 3,
            color: 'rgba(139, 69, 19, 0.4)',
            offsetX: 1,
            offsetY: 1
          })
      }
      .width(80)
      .height(80)
    }
    .width(100)
    .height(100)
    .position({ x: -30, y: -30 })
    
    // 添加光晕效果
    Circle()
      .width(120)
      .height(120)
      .fill('#5AC8FF')
      .opacity(0.15)
      .position({ x: -40, y: -40 })
  }

  @Builder
  drawGoldenStage() {
    // 黄金体阶段 - 金色韭菜带翅膀
    Column() {
      // 金色叶子
      Column() {
        Row() {
          // 左侧翅膀
          Path()
            .commands(`
              M 10,30
              Q 0,20 5,10
              Q 10,0 15,10
              Q 20,20 15,30
              Q 10,40 5,30
              Q 0,20 10,30
            `)
            .fill('#FFD700')
            .shadow({
              radius: 4,
              color: 'rgba(255, 215, 0, 0.6)',
              offsetX: 2,
              offsetY: 2
            })
          
          // 主体叶子
          Path()
            .commands(`
              M 25,40
              Q 15,20 20,0
              Q 25,-10 30,0
              Q 35,20 25,40
            `)
            .fill('#FFA500')
            .shadow({
              radius: 4,
              color: 'rgba(255, 165, 0, 0.6)',
              offsetX: 2,
              offsetY: 2
            })
          
          Path()
            .commands(`
              M 30,40
              Q 40,20 35,0
              Q 30,-10 25,0
              Q 20,20 30,40
            `)
            .fill('#FFD700')
            .shadow({
              radius: 4,
              color: 'rgba(255, 215, 0, 0.6)',
              offsetX: 2,
              offsetY: 2
            })
          
          Path()
            .commands(`
              M 35,40
              Q 45,20 40,0
              Q 35,-10 30,0
              Q 25,20 35,40
            `)
            .fill('#FFA500')
            .shadow({
              radius: 4,
              color: 'rgba(255, 165, 0, 0.6)',
              offsetX: 2,
              offsetY: 2
            })
          
          // 右侧翅膀
          Path()
            .commands(`
              M 50,30
              Q 60,20 55,10
              Q 50,0 45,10
              Q 40,20 45,30
              Q 50,40 55,30
              Q 60,20 50,30
            `)
            .fill('#FFD700')
            .shadow({
              radius: 4,
              color: 'rgba(255, 215, 0, 0.6)',
              offsetX: 2,
              offsetY: 2
            })
        }
        .width(80)
        .height(50)
        
        // 根部
        Rect()
          .width(15)
          .height(25)
          .fill('#DAA520')
          .position({ x: 32.5, y: 50 })
          .shadow({
            radius: 4,
            color: 'rgba(218, 165, 32, 0.6)',
            offsetX: 2,
            offsetY: 2
          })
      }
      .width(90)
      .height(90)
    }
    .width(120)
    .height(120)
    .position({ x: -40, y: -40 })
    
    // 添加光晕效果
    Circle()
      .width(140)
      .height(140)
      .fill('#A78BFA')
      .opacity(0.2)
      .position({ x: -50, y: -50 })
  }

  @Builder
  drawTranscendentStage() {
    // 幻化成人阶段 - 人形光灵
    Column() {
      // 光晕背景
      Circle()
        .width(80)
        .height(80)
        .fill('#FFD54F')
        .opacity(0.3)
        .shadow({
          radius: 8,
          color: 'rgba(255, 213, 79, 0.8)',
          offsetX: 0,
          offsetY: 0
        })
      
      // 人形身体
      Column() {
        // 头部
        Circle()
          .width(25)
          .height(25)
          .fill('#FFEB3B')
          .shadow({
            radius: 4,
            color: 'rgba(255, 235, 59, 0.8)',
            offsetX: 1,
            offsetY: 1
          })
        
        // 身体
        Path()
          .commands(`
            M 12.5,30
            L 12.5,55
            Q 12.5,65 20,65
            Q 27.5,65 27.5,55
            L 27.5,30
          `)
          .fill('#FFF59D')
          .shadow({
            radius: 4,
            color: 'rgba(255, 245, 157, 0.8)',
            offsetX: 1,
            offsetY: 1
          })
        
        // 手臂
        Path()
          .commands(`
            M 12.5,35
            L 5,45
            Q 2.5,47.5 5,50
            Q 7.5,52.5 10,50
            L 12.5,45
          `)
          .fill('#FFF59D')
          .shadow({
            radius: 3,
            color: 'rgba(255, 245, 157, 0.8)',
            offsetX: 1,
            offsetY: 1
          })
        
        Path()
          .commands(`
            M 27.5,35
            L 35,45
            Q 37.5,47.5 35,50
            Q 32.5,52.5 30,50
            L 27.5,45
          `)
          .fill('#FFF59D')
          .shadow({
            radius: 3,
            color: 'rgba(255, 245, 157, 0.8)',
            offsetX: 1,
            offsetY: 1
          })
        
        // 腿部
        Path()
          .commands(`
            M 15,55
            L 15,70
            Q 15,72.5 17.5,72.5
            Q 20,72.5 20,70
            L 20,55
          `)
          .fill('#FFF59D')
          .shadow({
            radius: 3,
            color: 'rgba(255, 245, 157, 0.8)',
            offsetX: 1,
            offsetY: 1
          })
        
        Path()
          .commands(`
            M 20,55
            L 20,70
            Q 20,72.5 22.5,72.5
            Q 25,72.5 25,70
            L 25,55
          `)
          .fill('#FFF59D')
          .shadow({
            radius: 3,
            color: 'rgba(255, 245, 157, 0.8)',
            offsetX: 1,
            offsetY: 1
          })
      }
      .width(50)
      .height(80)
      .position({ x: -15, y: -25 })
    }
    .width(100)
    .height(100)
    .position({ x: -30, y: -30 })
    
    // 外层光晕
    Circle()
      .width(120)
      .height(120)
      .fill('#FFD54F')
      .opacity(0.15)
      .position({ x: -40, y: -40 })
  }
}