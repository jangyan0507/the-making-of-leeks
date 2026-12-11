import { GrowthStage } from '../common/GrowthModel';

/**
 * 卡通人物组件 - 真正的卡通风格角色
 * 五个成长阶段：小韭菜 -> 韭菜少年 -> 韭菜勇士 -> 韭菜英雄 -> 韭菜神
 */
@Component
export struct CartoonCharacter {
  @Prop stage: GrowthStage = GrowthStage.MOTE;
  @Prop bodyAngle: number = 0;
  @Prop scaleValue: number = 1;

  onTap: () => void = () => {
  };

  build() {
    Stack() {
      // 根据不同阶段绘制不同的卡通人物
      if (this.stage === GrowthStage.MOTE) {
        this.drawLittleLeek()
      } else if (this.stage === GrowthStage.SHARD) {
        this.drawLeekBoy()
      } else if (this.stage === GrowthStage.BEAST) {
        this.drawLeekWarrior()
      } else if (this.stage === GrowthStage.WING) {
        this.drawLeekHero()
      } else {
        this.drawLeekGod()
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
  drawLittleLeek() {
    // 小韭菜 - 可爱的儿童形象
    Column() {
      // 头部 - 圆圆的脑袋
      Circle()
        .width(35)
        .height(35)
        .fill('#FFE4B5') // 肤色
        .shadow({
          radius: 4,
          color: 'rgba(255, 228, 181, 0.5)',
          offsetX: 2,
          offsetY: 2
        })
      
      // 眼睛
      Column() {
        Circle()
          .width(6)
          .height(6)
          .fill('#000000')
          .position({ x: 8, y: 10 })
        
        Circle()
          .width(6)
          .height(6)
          .fill('#000000')
          .position({ x: 21, y: 10 })
        
        // 嘴巴 - 微笑
        Path()
          .commands('M 15,20 Q 17.5,25 20,20')
          .stroke('#FF69B4')
          .strokeWidth(2)
          .fillOpacity(0)
      }
      .width(35)
      .height(30)
      .position({ x: 0, y: 5 })
      
      // 身体 - 简单的身体
      Rect()
        .width(25)
        .height(30)
        .fill('#90EE90') // 绿色衣服
        .position({ x: 5, y: 40 })
        .borderRadius({ topLeft: 10, topRight: 10, bottomLeft: 5, bottomRight: 5 })
      
      // 手臂
      Column() {
        // 左臂
        Circle()
          .width(8)
          .height(20)
          .fill('#90EE90')
          .position({ x: -3, y: 45 })
          .borderRadius(50)
        
        // 右臂
        Circle()
          .width(8)
          .height(20)
          .fill('#90EE90')
          .position({ x: 20, y: 45 })
          .borderRadius(50)
      }
      .width(35)
      .height(25)
      .position({ x: 0, y: 40 })
      
      // 腿
      Column() {
        // 左腿
        Circle()
          .width(8)
          .height(20)
          .fill('#4169E1') // 蓝色裤子
          .position({ x: 7, y: 70 })
          .borderRadius(50)
        
        // 右腿
        Circle()
          .width(8)
          .height(20)
          .fill('#4169E1') // 蓝色裤子
          .position({ x: 20, y: 70 })
          .borderRadius(50)
      }
      .width(35)
      .height(25)
      .position({ x: 0, y: 70 })
      
      // 头上的小叶子装饰
      Path()
        .commands('M 17.5,0 Q 12.5,-5 17.5,-10 Q 22.5,-5 17.5,0')
        .fill('#228B22')
        .position({ x: 0, y: -5 })
    }
    .width(80)
    .height(100)
    .position({ x: -20, y: -30 })
    
    // 添加可爱的小光晕
    Circle()
      .width(100)
      .height(100)
      .fill('#90EE90')
      .opacity(0.1)
      .position({ x: -30, y: -40 })
  }

  @Builder
  drawLeekBoy() {
    // 韭菜少年 - 少年形象
    Column() {
      // 头部
      Circle()
        .width(40)
        .height(40)
        .fill('#FFE4B5') // 肤色
        .shadow({
          radius: 4,
          color: 'rgba(255, 228, 181, 0.5)',
          offsetX: 2,
          offsetY: 2
        })
      
      // 头发 - 韭菜形状的头发
      Path()
        .commands('M 10,5 Q 5,0 10,-5 Q 15,0 20,-5 Q 25,0 30,-5 Q 35,0 40,5 Q 35,10 30,5 Q 25,10 20,5 Q 15,10 10,5')
        .fill('#228B22')
        .position({ x: 0, y: 0 })
      
      // 眼睛
      Column() {
        Circle()
          .width(7)
          .height(7)
          .fill('#000000')
          .position({ x: 9, y: 12 })
        
        Circle()
          .width(7)
          .height(7)
          .fill('#000000')
          .position({ x: 24, y: 12 })
        
        // 眉毛
        Path()
          .commands('M 9,8 Q 12.5,6 16,8')
          .stroke('#000000')
          .strokeWidth(2)
          .fillOpacity(0)
          .position({ x: 0, y: 0 })
        
        Path()
          .commands('M 24,8 Q 27.5,6 31,8')
          .stroke('#000000')
          .strokeWidth(2)
          .fillOpacity(0)
          .position({ x: 0, y: 0 })
        
        // 嘴巴 - 开心的笑容
        Path()
          .commands('M 12,22 Q 20,28 28,22')
          .stroke('#FF69B4')
          .strokeWidth(2)
          .fillOpacity(0)
      }
      .width(40)
      .height(35)
      .position({ x: 0, y: 5 })
      
      // 身体 - 更强壮的身体
      Rect()
        .width(30)
        .height(35)
        .fill('#32CD32') // 更深的绿色衣服
        .position({ x: 5, y: 45 })
        .borderRadius({ topLeft: 12, topRight: 12, bottomLeft: 6, bottomRight: 6 })
      
      // 手臂 - 更强壮
      Column() {
        // 左臂
        Circle()
          .width(10)
          .height(25)
          .fill('#32CD32')
          .position({ x: -5, y: 50 })
          .borderRadius(50)
        
        // 右臂
        Circle()
          .width(10)
          .height(25)
          .fill('#32CD32')
          .position({ x: 25, y: 50 })
          .borderRadius(50)
      }
      .width(40)
      .height(30)
      .position({ x: 0, y: 45 })
      
      // 腿 - 更长
      Column() {
        // 左腿
        Circle()
          .width(10)
          .height(30)
          .fill('#4169E1') // 蓝色裤子
          .position({ x: 8, y: 80 })
          .borderRadius(50)
        
        // 右腿
        Circle()
          .width(10)
          .height(30)
          .fill('#4169E1') // 蓝色裤子
          .position({ x: 22, y: 80 })
          .borderRadius(50)
      }
      .width(40)
      .height(35)
      .position({ x: 0, y: 80 })
      
      // 腰带
      Rect()
        .width(35)
        .height(4)
        .fill('#FFD700') // 金色腰带
        .position({ x: 2.5, y: 80 })
    }
    .width(90)
    .height(120)
    .position({ x: -25, y: -40 })
    
    // 少年版光晕
    Circle()
      .width(110)
      .height(110)
      .fill('#32CD32')
      .opacity(0.15)
      .position({ x: -35, y: -50 })
  }

  @Builder
  drawLeekWarrior() {
    // 韭菜勇士 - 英雄形象
    Column() {
      // 头部
      Circle()
        .width(45)
        .height(45)
        .fill('#FFE4B5') // 肤色
        .shadow({
          radius: 5,
          color: 'rgba(255, 228, 181, 0.5)',
          offsetX: 2,
          offsetY: 2
        })
      
      // 头发 - 更茂密的韭菜头发
      Path()
        .commands('M 8,2 Q 3,-3 8,-8 Q 13,-3 18,-8 Q 23,-3 28,-8 Q 33,-3 38,-8 Q 43,-3 48,2 Q 43,8 38,2 Q 33,8 28,2 Q 23,8 18,2 Q 13,8 8,2')
        .fill('#228B22')
        .position({ x: 0, y: 0 })
      
      // 眼睛 - 更有神的眼睛
      Column() {
        Circle()
          .width(8)
          .height(8)
          .fill('#000000')
          .position({ x: 10, y: 14 })
        
        Circle()
          .width(8)
          .height(8)
          .fill('#000000')
          .position({ x: 27, y: 14 })
        
        // 眉毛 - 更粗的眉毛
        Path()
          .commands('M 10,10 Q 14,7 18,10')
          .stroke('#000000')
          .strokeWidth(3)
          .fillOpacity(0)
          .position({ x: 0, y: 0 })
        
        Path()
          .commands('M 27,10 Q 31,7 35,10')
          .stroke('#000000')
          .strokeWidth(3)
          .fillOpacity(0)
          .position({ x: 0, y: 0 })
        
        // 嘴巴 - 自信的微笑
        Path()
          .commands('M 14,24 Q 22.5,30 31,24')
          .stroke('#FF69B4')
          .strokeWidth(2)
          .fillOpacity(0)
      }
      .width(45)
      .height(40)
      .position({ x: 0, y: 5 })
      
      // 身体 - 勇士的盔甲
      Rect()
        .width(35)
        .height(40)
        .fill('#4169E1') // 蓝色盔甲
        .position({ x: 5, y: 50 })
        .borderRadius({ topLeft: 15, topRight: 15, bottomLeft: 8, bottomRight: 8 })
      
      // 盔甲装饰
      Rect()
        .width(30)
        .height(6)
        .fill('#FFD700') // 金色装饰
        .position({ x: 7.5, y: 60 })
      
      // 手臂 - 更强壮
      Column() {
        // 左臂
        Circle()
          .width(12)
          .height(30)
          .fill('#4169E1')
          .position({ x: -7, y: 55 })
          .borderRadius(50)
        
        // 右臂
        Circle()
          .width(12)
          .height(30)
          .fill('#4169E1')
          .position({ x: 30, y: 55 })
          .borderRadius(50)
      }
      .width(50)
      .height(35)
      .position({ x: 0, y: 50 })
      
      // 腿 - 更强壮的腿
      Column() {
        // 左腿
        Circle()
          .width(12)
          .height(35)
          .fill('#2F4F4F') // 深色裤子
          .position({ x: 9, y: 90 })
          .borderRadius(50)
        
        // 右腿
        Circle()
          .width(12)
          .height(35)
          .fill('#2F4F4F') // 深色裤子
          .position({ x: 24, y: 90 })
          .borderRadius(50)
      }
      .width(45)
      .height(40)
      .position({ x: 0, y: 90 })
      
      // 勋章
      Circle()
        .width(12)
        .height(12)
        .fill('#FFD700')
        .position({ x: 16.5, y: 55 })
        .shadow({
          radius: 3,
          color: 'rgba(255, 215, 0, 0.6)',
          offsetX: 1,
          offsetY: 1
        })
    }
    .width(100)
    .height(140)
    .position({ x: -30, y: -50 })
    
    // 勇士版光晕
    Circle()
      .width(120)
      .height(120)
      .fill('#4169E1')
      .opacity(0.2)
      .position({ x: -40, y: -60 })
  }

  @Builder
  drawLeekHero() {
    // 韭菜英雄 - 英雄形象
    Column() {
      // 头部
      Circle()
        .width(50)
        .height(50)
        .fill('#FFE4B5') // 肤色
        .shadow({
          radius: 6,
          color: 'rgba(255, 228, 181, 0.5)',
          offsetX: 3,
          offsetY: 3
        })
      
      // 头发 - 英雄的韭菜头发
      Path()
        .commands('M 5,-2 Q 0,-8 5,-14 Q 10,-8 15,-14 Q 20,-8 25,-14 Q 30,-8 35,-14 Q 40,-8 45,-14 Q 50,-8 55,-2 Q 50,5 45,-2 Q 40,5 35,-2 Q 30,5 25,-2 Q 20,5 15,-2 Q 10,5 5,-2')
        .fill('#FFD700') // 金色头发
        .position({ x: 0, y: 0 })
      
      // 眼睛 - 英雄的眼睛
      Column() {
        Circle()
          .width(10)
          .height(10)
          .fill('#000000')
          .position({ x: 12, y: 16 })
        
        Circle()
          .width(10)
          .height(10)
          .fill('#000000')
          .position({ x: 28, y: 16 })
        
        // 眉毛 - 英气的眉毛
        Path()
          .commands('M 12,12 Q 17,8 22,12')
          .stroke('#000000')
          .strokeWidth(4)
          .fillOpacity(0)
          .position({ x: 0, y: 0 })
        
        Path()
          .commands('M 28,12 Q 33,8 38,12')
          .stroke('#000000')
          .strokeWidth(4)
          .fillOpacity(0)
          .position({ x: 0, y: 0 })
        
        // 嘴巴 - 英雄的微笑
        Path()
          .commands('M 16,26 Q 25,33 34,26')
          .stroke('#FF69B4')
          .strokeWidth(3)
          .fillOpacity(0)
      }
      .width(50)
      .height(45)
      .position({ x: 0, y: 5 })
      
      // 身体 - 英雄的战甲
      Rect()
        .width(40)
        .height(45)
        .fill('#FFD700') // 金色战甲
        .position({ x: 5, y: 55 })
        .borderRadius({ topLeft: 18, topRight: 18, bottomLeft: 10, bottomRight: 10 })
      
      // 战甲装饰
      Rect()
        .width(35)
        .height(8)
        .fill('#FFA500') // 橙色装饰
        .position({ x: 7.5, y: 65 })
      
      // 手臂 - 英雄的臂膀
      Column() {
        // 左臂
        Circle()
          .width(14)
          .height(35)
          .fill('#FFD700')
          .position({ x: -9, y: 60 })
          .borderRadius(50)
        
        // 右臂
        Circle()
          .width(14)
          .height(35)
          .fill('#FFD700')
          .position({ x: 35, y: 60 })
          .borderRadius(50)
      }
      .width(55)
      .height(40)
      .position({ x: 0, y: 55 })
      
      // 腿 - 英雄的腿部
      Column() {
        // 左腿
        Circle()
          .width(14)
          .height(40)
          .fill('#FFA500') // 橙色裤子
          .position({ x: 10, y: 100 })
          .borderRadius(50)
        
        // 右腿
        Circle()
          .width(14)
          .height(40)
          .fill('#FFA500') // 橙色裤子
          .position({ x: 26, y: 100 })
          .borderRadius(50)
      }
      .width(50)
      .height(45)
      .position({ x: 0, y: 100 })
      
      // 英雄勋章
      Circle()
        .width(15)
        .height(15)
        .fill('#FF0000') // 红色勋章
        .position({ x: 17.5, y: 60 })
        .shadow({
          radius: 4,
          color: 'rgba(255, 0, 0, 0.6)',
          offsetX: 2,
          offsetY: 2
        })
    }
    .width(110)
    .height(160)
    .position({ x: -35, y: -60 })
    
    // 英雄版光晕
    Circle()
      .width(140)
      .height(140)
      .fill('#FFD700')
      .opacity(0.25)
      .position({ x: -45, y: -70 })
  }

  @Builder
  drawLeekGod() {
    // 韭菜神 - 神祇形象
    Column() {
      // 头部 - 带光环
      Circle()
        .width(60)
        .height(60)
        .fill('#FFFACD') // 金肤色
        .shadow({
          radius: 8,
          color: 'rgba(255, 250, 205, 0.8)',
          offsetX: 4,
          offsetY: 4
        })
      
      // 神圣光环
      Circle()
        .width(80)
        .height(80)
        .fillOpacity(0)
        .stroke('#FFD700')
        .strokeWidth(3)
        .position({ x: -10, y: -10 })
      
      // 头发 - 神圣的韭菜头发
      Path()
        .commands('M 0,-5 Q -10,-15 0,-25 Q 10,-15 20,-25 Q 30,-15 40,-25 Q 50,-15 60,-25 Q 70,-15 80,-5 Q 70,5 60,-5 Q 50,5 40,-5 Q 30,5 20,-5 Q 10,5 0,-5')
        .fill('#FFD700')
        .position({ x: -10, y: 0 })
      
      // 眼睛 - 神圣的眼睛
      Column() {
        Circle()
          .width(12)
          .height(12)
          .fill('#000000')
          .position({ x: 15, y: 20 })
        
        Circle()
          .width(12)
          .height(12)
          .fill('#000000')
          .position({ x: 33, y: 20 })
        
        // 眉毛 - 神圣的眉毛
        Path()
          .commands('M 15,15 Q 21,10 27,15')
          .stroke('#000000')
          .strokeWidth(5)
          .fillOpacity(0)
          .position({ x: 0, y: 0 })
        
        Path()
          .commands('M 33,15 Q 39,10 45,15')
          .stroke('#000000')
          .strokeWidth(5)
          .fillOpacity(0)
          .position({ x: 0, y: 0 })
        
        // 嘴巴 - 神圣的微笑
        Path()
          .commands('M 18,30 Q 30,38 42,30')
          .stroke('#FF69B4')
          .strokeWidth(4)
          .fillOpacity(0)
      }
      .width(60)
      .height(50)
      .position({ x: 0, y: 10 })
      
      // 身体 - 神圣的长袍
      Rect()
        .width(45)
        .height(50)
        .fill('#FFD700') // 金色长袍
        .position({ x: 7.5, y: 60 })
        .borderRadius({ topLeft: 20, topRight: 20, bottomLeft: 12, bottomRight: 12 })
      
      // 长袍装饰
      Rect()
        .width(40)
        .height(10)
        .fill('#FFA500') // 橙色装饰
        .position({ x: 10, y: 70 })
      
      // 手臂 - 神圣的手臂
      Column() {
        // 左臂
        Circle()
          .width(16)
          .height(40)
          .fill('#FFD700')
          .position({ x: -11, y: 65 })
          .borderRadius(50)
        
        // 右臂
        Circle()
          .width(16)
          .height(40)
          .fill('#FFD700')
          .position({ x: 41, y: 65 })
          .borderRadius(50)
      }
      .width(60)
        .height(45)
        .position({ x: 0, y: 60 })
      
      // 腿 - 神圣的长袍
      Column() {
        // 左腿
        Circle()
          .width(16)
          .height(45)
          .fill('#FFA500') // 橙色长袍
          .position({ x: 12, y: 110 })
          .borderRadius(50)
        
        // 右腿
        Circle()
          .width(16)
          .height(45)
          .fill('#FFA500') // 橙色长袍
          .position({ x: 32, y: 110 })
          .borderRadius(50)
      }
      .width(60)
      .height(50)
      .position({ x: 0, y: 110 })
      
      // 神圣符号
      Path()
        .commands('M 30,75 L 30,85 M 25,80 L 35,80')
        .stroke('#FF0000')
        .strokeWidth(4)
        .position({ x: 0, y: 0 })
    }
    .width(120)
    .height(180)
    .position({ x: -40, y: -70 })
    
    // 神圣光晕
    Circle()
      .width(160)
      .height(160)
      .fill('#FFD700')
      .opacity(0.3)
      .position({ x: -60, y: -80 })
  }
}