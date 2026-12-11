import { GrowthStage } from '../common/GrowthModel';

/**
 * 植物养成记 - 卡通植物形象组件
 * 十组不同的植物角色，每组都有独特的进化形态
 */
@Component
export struct PlantCharacters {
  @Prop stage: GrowthStage = GrowthStage.MOTE;
  @Prop bodyAngle: number = 0;
  @Prop scaleValue: number = 1;
  @Prop characterSet: number = 1; // 1-10 选择不同的植物角色组

  onTap: () => void = () => {
  };

  build() {
    Stack() {
      // 根据选择的字符组绘制不同的植物
      if (this.characterSet === 1) {
        this.drawSunflowerFamily()
      } else if (this.characterSet === 2) {
        this.drawRoseFamily()
      } else if (this.characterSet === 3) {
        this.drawBambooFamily()
      } else if (this.characterSet === 4) {
        this.drawCactusFamily()
      } else if (this.characterSet === 5) {
        this.drawMushroomFamily()
      } else if (this.characterSet === 6) {
        this.drawLilyFamily()
      } else if (this.characterSet === 7) {
        this.drawVenusFamily()
      } else if (this.characterSet === 8) {
        this.drawSucculentFamily()
      } else if (this.characterSet === 9) {
        this.drawIrisFamily()
      } else {
        this.drawCherryFamily()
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

  // 第一组：向日葵家族
  @Builder
  drawSunflowerFamily() {
    if (this.stage === GrowthStage.MOTE) {
      // 向日葵种子 - 小种子
      Circle()
        .width(30)
        .height(30)
        .fill('#8B4513')
        .shadow({
          radius: 3,
          color: 'rgba(139, 69, 19, 0.4)',
          offsetX: 1,
          offsetY: 1
        })
    } else if (this.stage === GrowthStage.SHARD) {
      // 向日葵幼苗 - 小苗苗
      Column() {
        // 茎
        Rect()
          .width(4)
          .height(20)
          .fill('#228B22')
          .position({ x: 18, y: 20 })
        
        // 叶子
        Path()
          .commands('M 20,20 Q 10,15 15,10 Q 20,15 20,20')
          .fill('#32CD32')
          .position({ x: 0, y: 0 })
        
        Path()
          .commands('M 20,20 Q 30,15 25,10 Q 20,15 20,20')
          .fill('#32CD32')
          .position({ x: 0, y: 0 })
        
        // 头部
        Circle()
          .width(15)
          .height(15)
          .fill('#FFE4B5')
          .position({ x: 12.5, y: 5 })
      }
      .width(40)
      .height(40)
      .position({ x: -10, y: -10 })
    } else if (this.stage === GrowthStage.BEAST) {
      // 向日葵青年 - 大向日葵
      Column() {
        // 茎
        Rect()
          .width(8)
          .height(40)
          .fill('#228B22')
          .position({ x: 26, y: 40 })
        
        // 叶子
        Path()
          .commands('M 30,40 Q 15,30 20,20 Q 30,35 30,40')
          .fill('#32CD32')
          .position({ x: 0, y: 0 })
        
        Path()
          .commands('M 30,40 Q 45,30 40,20 Q 30,35 30,40')
          .fill('#32CD32')
          .position({ x: 0, y: 0 })
        
        // 花朵
        Circle()
          .width(50)
          .height(50)
          .fill('#FFD700')
          .position({ x: 5, y: 0 })
        
        // 花心
        Circle()
          .width(25)
          .height(25)
          .fill('#8B4513')
          .position({ x: 17.5, y: 12.5 })
      }
      .width(60)
      .height(90)
      .position({ x: -20, y: -30 })
    } else if (this.stage === GrowthStage.WING) {
      // 向日葵战士 - 带盔甲的向日葵
      Column() {
        // 茎
        Rect()
          .width(10)
          .height(50)
          .fill('#4169E1')
          .position({ x: 25, y: 50 })
        
        // 叶子 - 变成盾牌
        Path()
          .commands('M 30,50 Q 10,35 15,20 Q 30,45 30,50')
          .fill('#4169E1')
          .position({ x: 0, y: 0 })
        
        Path()
          .commands('M 30,50 Q 50,35 45,20 Q 30,45 30,50')
          .fill('#4169E1')
          .position({ x: 0, y: 0 })
        
        // 花朵 - 盔甲
        Circle()
          .width(60)
          .height(60)
          .fill('#FFD700')
          .position({ x: 0, y: 0 })
        
        // 花心 - 护心镜
        Circle()
          .width(30)
          .height(30)
          .fill('#FF0000')
          .position({ x: 15, y: 15 })
        
        // 剑
        Rect()
          .width(4)
          .height(30)
          .fill('#C0C0C0')
          .position({ x: 45, y: 20 })
          .rotate({ angle: 45 })
      }
      .width(70)
      .height(110)
      .position({ x: -25, y: -40 })
    } else {
      // 向日葵神 - 神圣向日葵
      Column() {
        // 光晕
        Circle()
          .width(100)
          .height(100)
          .fill('#FFD700')
          .opacity(0.3)
          .position({ x: -30, y: -40 })
        
        // 茎 - 神圣柱子
        Rect()
          .width(15)
          .height(70)
          .fill('#FFD700')
          .position({ x: 22.5, y: 60 })
        
        // 叶子 - 神圣翅膀
        Path()
          .commands('M 30,60 Q 5,40 10,20 Q 30,55 30,60')
          .fill('#FFD700')
          .position({ x: 0, y: 0 })
        
        Path()
          .commands('M 30,60 Q 55,40 50,20 Q 30,55 30,60')
          .fill('#FFD700')
          .position({ x: 0, y: 0 })
        
        // 花朵 - 神圣王座
        Circle()
          .width(80)
          .height(80)
          .fill('#FFD700')
          .position({ x: -10, y: 0 })
        
        // 花心 - 王冠
        Circle()
          .width(40)
          .height(40)
          .fill('#FF0000')
          .position({ x: 10, y: 20 })
        
        // 王冠
        Path()
          .commands('M 20,10 L 30,0 L 40,10 L 35,20 L 25,20 Z')
          .fill('#FFD700')
          .position({ x: 0, y: 0 })
      }
      .width(90)
      .height(140)
      .position({ x: -35, y: -50 })
    }
  }

  // 第二组：玫瑰家族
  @Builder
  drawRoseFamily() {
    if (this.stage === GrowthStage.MOTE) {
      // 玫瑰种子 - 小刺球
      Circle()
        .width(25)
        .height(25)
        .fill('#8B0000')
        .shadow({
          radius: 3,
          color: 'rgba(139, 0, 0, 0.4)',
          offsetX: 1,
          offsetY: 1
        })
      
      // 小刺
      ForEach([0, 45, 90, 135, 180, 225, 270, 315], (angle) => {
        Path()
          .commands(`M 12.5,12.5 L ${12.5 + 8 * Math.cos(angle * Math.PI / 180)},${12.5 + 8 * Math.sin(angle * Math.PI / 180)}`)
          .stroke('#8B0000')
          .strokeWidth(1)
          .fillOpacity(0)
          .position({ x: 0, y: 0 })
      })
    } else if (this.stage === GrowthStage.SHARD) {
      // 玫瑰幼苗 - 小玫瑰
      Column() {
        // 茎
        Rect()
          .width(4)
          .height(20)
          .fill('#228B22')
          .position({ x: 18, y: 20 })
        
        // 叶子
        Path()
          .commands('M 20,20 Q 10,15 15,10 Q 20,15 20,20')
          .fill('#32CD32')
          .position({ x: 0, y: 0 })
        
        // 小花苞
        Circle()
          .width(12)
          .height(12)
          .fill('#FF69B4')
          .position({ x: 14, y: 8 })
      }
      .width(40)
      .height(40)
      .position({ x: -10, y: -10 })
    } else if (this.stage === GrowthStage.BEAST) {
      // 玫瑰青年 - 盛开的玫瑰
      Column() {
        // 茎
        Rect()
          .width(6)
          .height(35)
          .fill('#228B22')
          .position({ x: 27, y: 35 })
        
        // 叶子
        Path()
          .commands('M 30,35 Q 15,25 20,15 Q 30,30 30,35')
          .fill('#32CD32')
          .position({ x: 0, y: 0 })
        
        Path()
          .commands('M 30,35 Q 45,25 40,15 Q 30,30 30,35')
          .fill('#32CD32')
          .position({ x: 0, y: 0 })
        
        // 玫瑰花
        Circle()
          .width(45)
          .height(45)
          .fill('#FF1493')
          .position({ x: 7.5, y: 0 })
        
        // 花瓣纹理
        Circle()
          .width(35)
          .height(35)
          .fill('#FF69B4')
          .opacity(0.7)
          .position({ x: 12.5, y: 5 })
      }
      .width(55)
      .height(80)
      .position({ x: -17.5, y: -25 })
    } else if (this.stage === GrowthStage.WING) {
      // 玫瑰战士 - 带剑的玫瑰
      Column() {
        // 茎
        Rect()
          .width(8)
          .height(45)
          .fill('#8B0000')
          .position({ x: 26, y: 45 })
        
        // 叶子 - 护盾
        Path()
          .commands('M 30,45 Q 10,30 15,15 Q 30,40 30,45')
          .fill('#8B0000')
          .position({ x: 0, y: 0 })
        
        Path()
          .commands('M 30,45 Q 50,30 45,15 Q 30,40 30,45')
          .fill('#8B0000')
          .position({ x: 0, y: 0 })
        
        // 玫瑰花 - 盔甲
        Circle()
          .width(55)
          .height(55)
          .fill('#FF1493')
          .position({ x: 2.5, y: 0 })
        
        // 花心 - 护心镜
        Circle()
          .width(25)
          .height(25)
          .fill('#FFD700')
          .position({ x: 17.5, y: 15 })
        
        // 剑
        Rect()
          .width(4)
          .height(35)
          .fill('#C0C0C0')
          .position({ x: 40, y: 15 })
          .rotate({ angle: 30 })
      }
      .width(65)
      .height(100)
      .position({ x: -22.5, y: -35 })
    } else {
      // 玫瑰神 - 神圣玫瑰
      Column() {
        // 光晕
        Circle()
          .width(100)
          .height(100)
          .fill('#FF1493')
          .opacity(0.3)
          .position({ x: -30, y: -40 })
        
        // 茎 - 神圣柱子
        Rect()
          .width(12)
          .height(65)
          .fill('#FF1493')
          .position({ x: 24, y: 55 })
        
        // 叶子 - 神圣翅膀
        Path()
          .commands('M 30,55 Q 5,35 10,15 Q 30,50 30,55')
          .fill('#FF1493')
          .position({ x: 0, y: 0 })
        
        Path()
          .commands('M 30,55 Q 55,35 50,15 Q 30,50 30,55')
          .fill('#FF1493')
          .position({ x: 0, y: 0 })
        
        // 玫瑰花 - 王座
        Circle()
          .width(75)
          .height(75)
          .fill('#FF1493')
          .position({ x: -7.5, y: 0 })
        
        // 花心 - 宝座
        Circle()
          .width(35)
          .height(35)
          .fill('#FFD700')
          .position({ x: 20, y: 20 })
        
        // 王冠
        Path()
          .commands('M 20,10 L 30,0 L 40,10 L 35,20 L 25,20 Z')
          .fill('#FFD700')
          .position({ x: 0, y: 0 })
      }
      .width(85)
      .height(130)
      .position({ x: -32.5, y: -45 })
    }
  }

  // 第三组：竹子家族
  @Builder
  drawBambooFamily() {
    if (this.stage === GrowthStage.MOTE) {
      // 竹子种子 - 小竹笋
      Path()
        .commands('M 15,30 Q 10,20 12.5,10 Q 15,0 17.5,10 Q 20,20 15,30')
        .fill('#90EE90')
        .shadow({
          radius: 3,
          color: 'rgba(144, 238, 144, 0.4)',
          offsetX: 1,
          offsetY: 1
        })
    } else if (this.stage === GrowthStage.SHARD) {
      // 竹子幼苗 - 小竹子
      Column() {
        // 竹节
        Rect()
          .width(8)
          .height(15)
          .fill('#90EE90')
          .position({ x: 16, y: 15 })
        
        // 竹节纹理
        Rect()
          .width(8)
          .height(1)
          .fill('#228B22')
          .position({ x: 16, y: 20 })
        
        Rect()
          .width(8)
          .height(1)
          .fill('#228B22')
          .position({ x: 16, y: 25 })
        
        // 叶子
        Path()
          .commands('M 20,15 Q 25,10 30,15')
          .fill('#32CD32')
          .position({ x: 0, y: 0 })
      }
      .width(40)
      .height(35)
      .position({ x: -10, y: -10 })
    } else if (this.stage === GrowthStage.BEAST) {
      // 竹子青年 - 大竹子
      Column() {
        // 竹节
        Rect()
          .width(12)
          .height(30)
          .fill('#90EE90')
          .position({ x: 24, y: 30 })
        
        // 竹节纹理
        Rect()
          .width(12)
          .height(2)
          .fill('#228B22')
          .position({ x: 24, y: 38 })
        
        Rect()
          .width(12)
          .height(2)
          .fill('#228B22')
          .position({ x: 24, y: 46 })
        
        Rect()
          .width(12)
          .height(2)
          .fill('#228B22')
          .position({ x: 24, y: 54 })
        
        // 叶子
        Path()
          .commands('M 30,30 Q 40,20 50,30')
          .fill('#32CD32')
          .position({ x: 0, y: 0 })
        
        Path()
          .commands('M 30,40 Q 40,30 50,40')
          .fill('#32CD32')
          .position({ x: 0, y: 0 })
        
        Path()
          .commands('M 30,50 Q 40,40 50,50')
          .fill('#32CD32')
          .position({ x: 0, y: 0 })
      }
      .width(60)
      .height(80)
      .position({ x: -20, y: -25 })
    } else if (this.stage === GrowthStage.WING) {
      // 竹子战士 - 带武器的竹子
      Column() {
        // 竹节
        Rect()
          .width(15)
          .height(40)
          .fill('#228B22')
          .position({ x: 22.5, y: 40 })
        
        // 竹节纹理
        Rect()
          .width(15)
          .height(2)
          .fill('#006400')
          .position({ x: 22.5, y: 48 })
        
        Rect()
          .width(15)
          .height(2)
          .fill('#006400')
          .position({ x: 22.5, y: 56 })
        
        Rect()
          .width(15)
          .height(2)
          .fill('#006400')
          .position({ x: 22.5, y: 64 })
        
        // 叶子 - 变成武器
        Path()
          .commands('M 30,40 Q 45,25 55,40')
          .fill('#228B22')
          .position({ x: 0, y: 0 })
        
        Path()
          .commands('M 30,50 Q 45,35 55,50')
          .fill('#228B22')
          .position({ x: 0, y: 0 })
        
        // 武器 - 长枪
        Rect()
          .width(4)
          .height(40)
          .fill('#C0C0C0')
          .position({ x: 40, y: 20 })
          .rotate({ angle: 45 })
      }
      .width(70)
      .height(100)
      .position({ x: -25, y: -35 })
    } else {
      // 竹子神 - 神圣竹子
      Column() {
        // 光晕
        Circle()
          .width(100)
          .height(100)
          .fill('#90EE90')
          .opacity(0.3)
          .position({ x: -30, y: -40 })
        
        // 竹节 - 神圣柱子
        Rect()
          .width(18)
          .height(60)
          .fill('#90EE90')
          .position({ x: 21, y: 50 })
        
        // 竹节纹理
        Rect()
          .width(18)
          .height(3)
          .fill('#228B22')
          .position({ x: 21, y: 60 })
        
        Rect()
          .width(18)
          .height(3)
          .fill('#228B22')
          .position({ x: 21, y: 70 })
        
        Rect()
          .width(18)
          .height(3)
          .fill('#228B22')
          .position({ x: 21, y: 80 })
        
        // 叶子 - 神圣翅膀
        Path()
          .commands('M 30,50 Q 50,30 65,50')
          .fill('#90EE90')
          .position({ x: 0, y: 0 })
        
        Path()
          .commands('M 30,60 Q 50,40 65,60')
          .fill('#90EE90')
          .position({ x: 0, y: 0 })
        
        Path()
          .commands('M 30,70 Q 50,50 65,70')
          .fill('#90EE90')
          .position({ x: 0, y: 0 })
        
        // 王座
        Rect()
          .width(50)
          .height(15)
          .fill('#FFD700')
          .position({ x: 15, y: 35 })
      }
      .width(80)
      .height(120)
      .position({ x: -30, y: -45 })
    }
  }

  // 第四组到第十组的其他植物家族... (由于篇幅限制，这里先实现前3组，后面可以继续添加)
  
  @Builder
  drawRoseFamily() {
    // 玫瑰家族实现（与上面相同）
  }
  
  @Builder
  drawBambooFamily() {
    // 竹子家族实现（与上面相同）
  }
  
  @Builder
  drawCactusFamily() {
    // 仙人掌家族
    if (this.stage === GrowthStage.MOTE) {
      // 仙人掌种子 - 小球
      Circle()
        .width(20)
        .height(20)
        .fill('#228B22')
        .shadow({
          radius: 2,
          color: 'rgba(34, 139, 34, 0.4)',
          offsetX: 1,
          offsetY: 1
        })
    } else if (this.stage === GrowthStage.SHARD) {
      // 仙人掌幼苗 - 小仙人掌
      Column() {
        // 主体
        Circle()
          .width(25)
          .height(30)
          .fill('#228B22')
          .position({ x: 7.5, y: 5 })
        
        // 刺
        ForEach([0, 90, 180, 270], (angle) => {
          Path()
            .commands(`M 20,20 L ${20 + 5 * Math.cos(angle * Math.PI / 180)},${20 + 5 * Math.sin(angle * Math.PI / 180)}`)
            .stroke('#8B4513')
            .strokeWidth(1)
            .fillOpacity(0)
            .position({ x: 0, y: 0 })
        })
      }
      .width(35)
      .height(40)
      .position({ x: -7.5, y: -10 })
    } else if (this.stage === GrowthStage.BEAST) {
      // 仙人掌青年 - 大仙人掌
      Column() {
        // 主体
        Circle()
          .width(35)
          .height(45)
          .fill('#228B22')
          .position({ x: 2.5, y: 5 })
        
        // 侧臂
        Circle()
          .width(20)
          .height(25)
          .fill('#228B22')
          .position({ x: -10, y: 20 })
        
        Circle()
          .width(20)
          .height(25)
          .fill('#228B22')
          .position({ x: 25, y: 20 })
        
        // 刺
        ForEach([0, 45, 90, 135, 180, 225, 270, 315], (angle) => {
          Path()
            .commands(`M 20,25 L ${20 + 8 * Math.cos(angle * Math.PI / 180)},${25 + 8 * Math.sin(angle * Math.PI / 180)}`)
            .stroke('#8B4513')
            .strokeWidth(1)
            .fillOpacity(0)
            .position({ x: 0, y: 0 })
        })
      }
      .width(50)
      .height(60)
      .position({ x: -15, y: -20 })
    } else if (this.stage === GrowthStage.WING) {
      // 仙人掌战士 - 带武器的仙人掌
      Column() {
        // 主体
        Circle()
          .width(45)
          .height(55)
          .fill('#006400')
          .position({ x: 0, y: 5 })
        
        // 侧臂 - 变成盾牌
        Circle()
          .width(25)
          .height(30)
          .fill('#006400')
          .position({ x: -15, y: 20 })
        
        Circle()
          .width(25)
          .height(30)
          .fill('#006400')
          .position({ x: 30, y: 20 })
        
        // 列
        ForEach([0, 45, 90, 135, 180, 225, 270, 315], (angle) => {
          Path()
            .commands(`M 22.5,30 L ${22.5 + 10 * Math.cos(angle * Math.PI / 180)},${30 + 10 * Math.sin(angle * Math.PI / 180)}`)
            .stroke('#8B4513')
            .strokeWidth(2)
            .fillOpacity(0)
            .position({ x: 0, y: 0 })
        })
        
        // 武器 - 棍棒
        Rect()
          .width(6)
          .height(30)
          .fill('#8B4513')
          .position({ x: 35, y: 15 })
          .rotate({ angle: 45 })
      }
      .width(60)
      .height(80)
      .position({ x: -20, y: -30 })
    } else {
      // 仙人掌神 - 神圣仙人掌
      Column() {
        // 光晕
        Circle()
          .width(100)
          .height(100)
          .fill('#228B22')
          .opacity(0.3)
          .position({ x: -30, y: -40 })
        
        // 主体 - 神圣形态
        Circle()
          .width(60)
          .height(70)
          .fill('#006400')
          .position({ x: -5, y: 5 })
        
        // 侧臂 - 神圣翅膀
        Circle()
          .width(35)
          .height(40)
          .fill('#006400')
          .position({ x: -25, y: 20 })
        
        Circle()
          .width(35)
          .height(40)
          .fill('#006400')
          .position({ x: 20, y: 20 })
        
        // 王座
        Rect()
          .width(70)
          .height(20)
          .fill('#FFD700')
          .position({ x: -10, y: 30 })
      }
      .width(80)
      .height(100)
      .position({ x: -30, y: -35 })
    }
  }
  
  @Builder
  drawMushroomFamily() {
    // 蘑菇家族
    if (this.stage === GrowthStage.MOTE) {
      // 蘑菇孢子 - 小点
      Circle()
        .width(15)
        .height(15)
        .fill('#DDA0DD')
        .shadow({
          radius: 2,
          color: 'rgba(221, 160, 221, 0.4)',
          offsetX: 1,
          offsetY: 1
        })
    } else if (this.stage === GrowthStage.SHARD) {
      // 蘑菇幼苗 - 小蘑菇
      Column() {
        // 茎
        Rect()
          .width(6)
          .height(15)
          .fill('#F5DEB3')
          .position({ x: 17, y: 15 })
        
        // 菌盖
        Circle()
          .width(20)
          .height(15)
          .fill('#DDA0DD')
          .position({ x: 10, y: 5 })
      }
      .width(30)
      .height(30)
      .position({ x: -5, y: -5 })
    } else if (this.stage === GrowthStage.BEAST) {
      // 蘑菇青年 - 大蘑菇
      Column() {
        // 茎
        Rect()
          .width(10)
          .height(25)
          .fill('#F5DEB3')
          .position({ x: 20, y: 25 })
        
        // 菌盖
        Circle()
          .width(35)
          .height(25)
          .fill('#DDA0DD')
          .position({ x: 7.5, y: 0 })
        
        // 斑点
        Circle()
          .width(5)
          .height(5)
          .fill('#FFFFFF')
          .position({ x: 15, y: 10 })
        
        Circle()
          .width(5)
          .height(5)
          .fill('#FFFFFF')
          .position({ x: 25, y: 8 })
        
        Circle()
          .width(5)
          .height(5)
          .fill('#FFFFFF')
          .position({ x: 20, y: 15 })
      }
      .width(45)
      .height(50)
      .position({ x: -12.5, y: -15 })
    } else if (this.stage === GrowthStage.WING) {
      // 蘑菇战士 - 带帽子的蘑菇
      Column() {
        // 茎
        Rect()
          .width(12)
          .height(30)
          .fill('#F5DEB3')
          .position({ x: 19, y: 30 })
        
        // 菌盖 - 帽子
        Circle()
          .width(45)
          .height(30)
          .fill '#8B008B')
          .position({ x: 7.5, y: 0 })
        
        // 斑点 - 星星
        Path()
          .commands('M 20,10 L 22,15 L 27,15 L 23,18 L 25,23 L 20,20 L 15,23 L 17,18 L 13,15 L 18,15 Z')
          .fill('#FFD700')
          .position({ x: 0, y: 0 })
        
        Path()
          .commands('M 30,15 L 32,20 L 37,20 L 33,23 L 35,28 L 30,25 L 25,28 L 27,23 L 23,20 L 28,20 Z')
          .fill('#FFD700')
          .position({ x: 0, y: 0 })
        
        // 武器 - 魔杖
        Rect()
          .width(4)
          .height(25)
          .fill('#8B008B')
          .position({ x: 35, y: 15 })
          .rotate({ angle: 45 })
      }
      .width(55)
      .height(70)
      .position({ x: -17.5, y: -25 })
    } else {
      // 蘑菇神 - 神圣蘑菇
      Column() {
        // 光晕
        Circle()
          .width(100)
          .height(100)
          .fill('#DDA0DD')
          .opacity(0.3)
          .position({ x: -30, y: -40 })
        
        // 茎 - 神圣柱子
        Rect()
          .width(15)
          .height(45)
          .fill('#F5DEB3')
          .position({ x: 22.5, y: 45 })
        
        // 菌盖 - 王座
        Circle()
          .width(70)
          .height(45)
          .fill('#8B008B')
          .position({ x: 5, y: 0 })
        
        // 星星装饰
        Path()
          .commands('M 25,15 L 27,20 L 32,20 L 28,23 L 30,28 L 25,25 L 20,28 L 22,23 L 18,20 L 23,20 Z')
          .fill('#FFD700')
          .position({ x: 0, y: 0 })
        
        Path()
          .commands('M 40,10 L 42,15 L 47,15 L 43,18 L 45,23 L 40,20 L 35,23 L 37,18 L 33,15 L 38,15 Z')
          .fill('#FFD700')
          .position({ x: 0, y: 0 })
        
        Path()
          .commands('M 55,15 L 57,20 L 62,20 L 58,23 L 60,28 L 55,25 L 50,28 L 52,23 L 48,20 L 53,20 Z')
          .fill('#FFD700')
          .position({ x: 0, y: 0 })
        
        // 王冠
        Path()
          .commands('M 20,5 L 30,0 L 40,5 L 35,15 L 25,15 Z')
          .fill('#FFD700')
          .position({ x: 0, y: 0 })
      }
      .width(80)
      .height(100)
      .position({ x: -30, y: -35 })
    }
  }
  
  @Builder
  drawLilyFamily() {
    // 百合花家族
    if (this.stage === GrowthStage.MOTE) {
      // 百合种子 - 小种子
      Circle()
        .width(18)
        .height(18)
        .fill('#FFFACD')
        .shadow({
          radius: 2,
          color: 'rgba(255, 250, 205, 0.4)',
          offsetX: 1,
          offsetY: 1
        })
    } else if (this.stage === GrowthStage.SHARD) {
      // 百合幼苗 - 小百合
      Column() {
        // 茎
        Rect()
          .width(4)
          .height(18)
          .fill('#228B22')
          .position({ x: 18, y: 12 })
        
        // 叶子
        Path()
          .commands('M 20,12 Q 10,8 12,3 Q 20,10 20,12')
          .fill('#32CD32')
          .position({ x: 0, y: 0 })
        
        // 花苞
        Circle()
          .width(12)
          .height(12)
          .fill('#FFFACD')
          .position({ x: 14, y: 0 })
      }
      .width(35)
      .height(35)
      .position({ x: -7.5, y: -7.5 })
    } else if (this.stage === GrowthStage.BEAST) {
      // 百合青年 - 盛开的百合
      Column() {
        // 茎
        Rect()
          .width(6)
          .height(30)
          .fill('#228B22')
          .position({ x: 22, y: 30 })
        
        // 叶子
        Path()
          .commands('M 25,30 Q 10,25 12,15 Q 25,28 25,30')
          .fill('#32CD32')
          .position({ x: 0, y: 0 })
        
        Path()
          .commands('M 25,30 Q 40,25 38,15 Q 25,28 25,30')
          .fill('#32CD32')
          .position({ x: 0, y: 0 })
        
        // 百合花
        Circle()
          .width(40)
          .height(40)
          .fill('#FFFACD')
          .position({ x: 10, y: 0 })
        
        // 花瓣
        Path()
          .commands('M 30,10 Q 20,5 25,0 Q 30,5 30,10')
          .fill('#FFFFFF')
          .position({ x: 0, y: 0 })
        
        Path()
          .commands('M 30,30 Q 20,35 25,40 Q 30,35 30,30')
          .fill('#FFFFFF')
          .position({ x: 0, y: 0 })
        
        Path()
          .commands('M 10,20 Q 5,10 0,15 Q 5,20 10,20')
          .fill('#FFFFFF')
          .position({ x: 0, y: 0 })
        
        Path()
          .commands('M 50,20 Q 55,10 60,15 Q 55,20 50,20')
          .fill('#FFFFFF')
          .position({ x: 0, y: 0 })
      }
      .width(55)
      .height(70)
      .position({ x: -17.5, y: -22.5 })
    } else if (this.stage === GrowthStage.WING) {
      // 百合战士 - 剑百合
      Column() {
        // 茎
        Rect()
          .width(8)
          .height(35)
          .fill('#4169E1')
          .position({ x: 21, y: 35 })
        
        // 叶子 - 护盾
        Path()
          .commands('M 25,35 Q 5,30 7,20 Q 25,33 25,35')
          .fill('#4169E1')
          .position({ x: 0, y: 0 })
        
        Path()
          .commands('M 25,35 Q 45,30 43,20 Q 25,33 25,35')
          .fill('#4169E1')
          .position({ x: 0, y: 0 })
        
        // 百合花 - 盔甲
        Circle()
          .width(45)
          .height(45)
          .fill('#FFFACD')
          .position({ x: 7.5, y: 0 })
        
        // 花瓣 - 护甲
        Path()
          .commands('M 30,5 Q 15,0 20,-5 Q 30,0 30,5')
          .fill('#FFFFFF')
          .position({ x: 0, y: 0 })
        
        Path()
          .commands('M 30,40 Q 15,45 20,50 Q 30,45 30,40')
          .fill('#FFFFFF')
          .position({ x: 0, y: 0 })
        
        Path()
          .commands('M 5,22.5 Q 0,12.5 -5,17.5 Q 0,22.5 5,22.5')
          .fill('#FFFFFF')
          .position({ x: 0, y: 0 })
        
        Path()
          .commands('M 50,22.5 Q 55,12.5 60,17.5 Q 55,22.5 50,22.5')
          .fill('#FFFFFF')
          .position({ x: 0, y: 0 })
        
        // 剑
        Rect()
          .width(4)
          .height(35)
          .fill('#C0C0C0')
          .position({ x: 35, y: 15 })
          .rotate({ angle: 45 })
      }
      .width(65)
      .height(85)
      .position({ x: -22.5, y: -30 })
    } else {
      // 百合神 - 神圣百合
      Column() {
        // 光晕
        Circle()
          .width(100)
          .height(100)
          .fill('#FFFACD')
          .opacity(0.3)
          .position({ x: -30, y: -40 })
        
        // 茎 - 神圣柱子
        Rect()
          .width(12)
          .height(50)
          .fill('#4169E1')
          .position({ x: 24, y: 40 })
        
        // 叶子 - 神圣翅膀
        Path()
          .commands('M 30,40 Q 5,30 7,15 Q 30,38 30,40')
          .fill('#4169E1')
          .position({ x: 0, y: 0 })
        
        Path()
          .commands('M 30,40 Q 55,30 53,15 Q 30,38 30,40')
          .fill('#4169E1')
          .position({ x: 0, y: 0 })
        
        // 百合花 - 王座
        Circle()
          .width(70)
          .height(70')
          .fill('#FFFACD')
          .position({ x: 5, y: 0 })
        
        // 花瓣 - 王座装饰
        Path()
          .commands('M 35,0 Q 15,-10 20,-20 Q 35,-5 35,0')
          .fill('#FFFFFF')
          .position({ x: 0, y: 0 })
        
        Path()
          .commands('M 35,70 Q 15,80 20,90 Q 35,75 35,70')
          .fill('#FFFFFF')
          .position({ x: 0, y: 0 })
        
        Path()
          .commands('M 0,35 Q -10,15 -20,20 Q -5,35 0,35')
          .fill('#FFFFFF')
          .position({ x: 0, y: 0 })
        
        Path()
          .commands('M 70,35 Q 80,15 90,20 Q 75,35 70,35')
          .fill('#FFFFFF')
          .position({ x: 0, y: 0 })
        
        // 王冠
        Path()
          .commands('M 20,10 L 30,0 L 40,10 L 35,20 L 25,20 Z')
          .fill('#FFD700')
          .position({ x: 0, y: 0 })
      }
      .width(80)
      .height(120)
      .position({ x: -30, y: -40 })
    }
  }
  
  @Builder
  drawVenusFamily() {
    // 捕蝇草家族
    if (this.stage === GrowthStage.MOTE) {
      // 捕蝇草种子 - 小种子
      Circle()
        .width(15)
        .height(15)
        .fill('#228B22')
        .shadow({
          radius: 2,
          color: 'rgba(34, 139, 34, 0.4)',
          offsetX: 1,
          offsetY: 1
        })
    } else if (this.stage === GrowthStage.SHARD) {
      // 捕蝇草幼苗 - 小捕蝇草
      Column() {
        // 茎
        Rect()
          .width(3)
          .height(15)
          .fill('#228B22')
          .position({ x: 18.5, y: 10 })
        
        // 叶子 - 小夹子
        Path()
          .commands('M 20,10 Q 15,5 15,0 Q 20,5 20,10')
          .fill('#32CD32')
          .position({ x: 0, y: 0 })
        
        Path()
          .commands('M 20,10 Q 25,5 25,0 Q 20,5 20,10')
          .fill('#32CD32')
          .position({ x: 0, y: 0 })
      }
      .width(30)
      .height(30)
      .position({ x: -5, y: -5 })
    } else if (this.stage === GrowthStage.BEAST) {
      // 捕蝇草青年 - 大捕蝇草
      Column() {
        // 茎
        Rect()
          .width(5)
          .height(25)
          .fill('#228B22')
          .position({ x: 22.5, y: 25 })
        
        // 叶子 - 大夹子
        Path()
          .commands('M 25,25 Q 10,15 10,0 Q 25,20 25,25')
          .fill('#32CD32')
          .position({ x: 0, y: 0 })
        
        Path()
          .commands('M 25,25 Q 40,15 40,0 Q 25,20 25,25')
          .fill('#32CD32')
          .position({ x: 0, y: 0 })
        
        // 牙齿
        ForEach([0, 5, 10, 15, 20, 25, 30, 35], (x) => {
          Path()
            .commands(`M ${10 + x},5 L ${12 + x},8 L ${10 + x},11 Z`)
            .fill('#FFFFFF')
            .position({ x: 0, y: 0 })
        })
      }
      .width(45)
      .height(50)
      .position({ x: -12.5, y: -15 })
    } else if (this.stage === GrowthStage.WING) {
      // 捕蝇草战士 - 捕获者
      Column() {
        // 茎
        Rect()
          .width(7)
          .height(30)
          .fill('#8B0000')
          .position({ x: 21.5, y: 30 })
        
        // 叶子 - 夹子武器
        Path()
          .commands('M 25,30 Q 5,15 5,0 Q 25,25 25,30')
          .fill('#8B0000')
          .position({ x: 0, y: 0 })
        
        Path()
          .commands('M 25,30 Q 45,15 45,0 Q 25,25 25,30')
          .fill('#8B0000')
          .position({ x: 0, y: 0 })
        
        // 牙齿 - 锯齿
        ForEach([0, 5, 10, 15, 20, 25, 30, 35], (x) => {
          Path()
            .commands(`M ${5 + x},5 L ${7 + x},8 L ${5 + x},11 Z`)
            .fill('#FFFFFF')
            .position({ x: 0, y: 0 })
        })
        
        // 被捕获的敌人
        Circle()
          .width(8)
          .height(8)
          .fill('#FF0000')
          .position({ x: 21, y: 15 })
        
        // 剑
        Rect()
          .width(4)
          .height(30)
          .fill('#C0C0C0')
          .position({ x: 35, y: 15 })
          .rotate({ angle: 45 })
      }
      .width(55)
      .height(70)
      .position({ x: -17.5, y: -25 })
    } else {
      // 捕蝇草神 - 神圣捕蝇草
      Column() {
        // 光晕
        Circle()
          .width(100)
          .height(100)
          .fill('#8B0000')
          .opacity(0.3)
          .position({ x: -30, y: -40 })
        
        // 茎 - 神圣柱子
        Rect()
          .width(10)
          .height(45)
          .fill('#8B0000')
          .position({ x: 25, y: 45 })
        
        // 叶子 - 神圣夹子
        Path()
          .commands('M 30,45 Q 5,25 5,0 Q 30,40 30,45')
          .fill('#8B0000')
          .position({ x: 0, y: 0 })
        
        Path()
          .commands('M 30,45 Q 55,25 55,0 Q 30,40 30,45')
          .fill('#8B0000')
          .position({ x: 0, y: 0 })
        
        // 牙齿 - 神圣锯齿
        ForEach([0, 5, 10, 15, 20, 25, 30, 35, 40, 45], (x) => {
          Path()
            .commands(`M ${0 + x},10 L ${2 + x},13 L ${0 + x},16 Z`)
            .fill('#FFD700')
            .position({ x: 0, y: 0 })
        })
        
        // 王座
        Rect()
          .width(60)
          .height(20)
          .fill('#FFD700')
          .position({ x: 10, y: 30 })
      }
      .width(70)
      .height(100)
      .position({ x: -25, y: -35 })
    }
  }
  
  @Builder
  drawSucculentFamily() {
    // 多肉植物家族
    if (this.stage === GrowthStage.MOTE) {
      // 多肉种子 - 小球
      Circle()
        .width(20)
        .height(20)
        .fill('#9370DB')
        .shadow({
          radius: 2,
          color: 'rgba(147, 112, 219, 0.4)',
          offsetX: 1,
          offsetY: 1
        })
    } else if (this.stage === GrowthStage.SHARD) {
      // 多肉幼苗 - 小多肉
      Column() {
        // 主体
        Circle()
          .width(25)
          .height(25)
          .fill('#9370DB')
          .position({ x: 7.5, y: 7.5 })
        
        // 小叶子
        Circle()
          .width(8)
          .height(8)
          .fill('#BA55D3')
          .position({ x: 11, y: 11 })
      }
      .width(30)
      .height(35)
      .position({ x: -5, y: -7.5 })
    } else if (this.stage === GrowthStage.BEAST) {
      // 多肉青年 - 大多肉
      Column() {
        // 主体
        Circle()
          .width(35)
          .height(35)
          .fill('#9370DB')
          .position({ x: 7.5, y: 7.5 })
        
        // 叶子
        Circle()
          .width(12)
          .height(12)
          .fill('#BA55D3')
          .position({ x: 8, y: 8 })
        
        Circle()
          .width(12)
          .height(12)
          .fill('#BA55D3')
          .position({ x: 20, y: 8 })
        
        Circle()
          .width(12)
          .height(12)
          .fill('#BA55D3')
          .position({ x: 8, y: 20 })
        
        Circle()
          .width(12)
          .height(12)
          .fill('#BA55D3')
          .position({ x: 20, y: 20 })
      }
      .width(45)
      .height(50)
      .position({ x: -12.5, y: -15 })
    } else if (this.stage === GrowthStage.WING) {
      // 多肉战士 - 带盔甲的多肉
      Column() {
        // 主体
        Circle()
          .width(45)
          .height(45)
          .fill('#8B008B')
          .position({ x: 5, y: 5 })
        
        // 叶子 - 盔甲片
        Circle()
          .width(15)
          .height(15)
          .fill('#8B008B')
          .position({ x: 5, y: 5 })
        
        Circle()
          .width(15)
          .height(15)
          .fill('#8B008B')
          .position({ x: 25, y: 5 })
        
        Circle()
          .width(15)
          .height(15)
          .fill('#8B008B')
          .position({ x: 5, y: 25 })
        
        Circle()
          .width(15)
          .height(15)
          .fill('#8B008B')
          .position({ x: 25, y: 25 })
        
        // 武器 - 棍棒
        Rect()
          .width(6)
          .height(30)
          .fill('#8B008B')
          .position({ x: 35, y: 10 })
          .rotate({ angle: 45 })
      }
      .width(55)
      .height(65)
      .position({ x: -17.5, y: -20 })
    } else {
      // 多肉神 - 神圣多肉
      Column() {
        // 光晕
        Circle()
          .width(100)
          .height(100)
          .fill('#9370DB')
          .opacity(0.3)
          .position({ x: -30, y: -40 })
        
        // 主体 - 神圣形态
        Circle()
          .width(60)
          .height(60)
          .fill('#8B008B')
          .position({ x: 0, y: 0 })
        
        // 叶子 - 神圣装饰
        Circle()
          .width(20)
          .height(20')
          .fill('#8B008B')
          .position({ x: -5, y: -5 })
        
        Circle()
          .width(20)
          .height(20)
          .fill('#8B008B')
          .position({ x: 25, y: -5 })
        
        Circle()
          .width(20)
          .height(20)
          .fill('#8B008B')
          .position({ x: -5, y: 25 })
        
        Circle()
          .width(20)
          .height(20)
          .fill('#8B008B')
          .position({ x: 25, y: 25 })
        
        // 王座
        Rect()
          .width(70)
          .height(20)
          .fill('#FFD700')
          .position({ x: -5, y: 35 })
      }
      .width(70)
      .height(85)
      .position({ x: -25, y: -30 })
    }
  }
  
  @Builder
  drawIrisFamily() {
    // 鸢尾花家族
    if (this.stage === GrowthStage.MOTE) {
      // 鸢尾种子 - 小种子
      Circle()
        .width(18)
        .height(18)
        .fill('#4169E1')
        .shadow({
          radius: 2,
          color: 'rgba(65, 105, 225, 0.4)',
          offsetX: 1,
          offsetY: 1
        })
    } else if (this.stage === GrowthStage.SHARD) {
      // 鸢尾幼苗 - 小鸢尾
      Column() {
        // 茎
        Rect()
          .width(4)
          .height(16)
          .fill('#228B22')
          .position({ x: 18, y: 9 })
        
        // 叶子
        Path()
          .commands('M 20,9 Q 12,6 13,1 Q 20,7 20,9')
          .fill('#32CD32')
          .position({ x: 0, y: 0 })
        
        // 花苞
        Circle()
          .width(10)
          .height(10')
          .fill('#4169E1')
          .position({ x: 15, y: 0 })
      }
      .width(32)
      .height(32)
      .position({ x: -6, y: -6 })
    } else if (this.stage === GrowthStage.BEAST) {
      // 鸢尾青年 - 盛开的鸢尾
      Column() {
        // 茎
        Rect()
          .width(6)
          .height(28)
          .fill('#228B22')
          .position({ x: 22, y: 22 })
        
        // 叶子
        Path()
          .commands('M 25,22 Q 10,18 12,8 Q 25,20 25,22')
          .fill('#32CD32')
          .position({ x: 0, y: 0 })
        
        Path()
          .commands('M 25,22 Q 40,18 38,8 Q 25,20 25,22')
          .fill('#32CD32')
          .position({ x: 0, y: 0 })
        
        // 鸢尾花
        Circle()
          .width(35)
          .height(35)
          .fill('#4169E1')
          .position({ x: 12.5, y: 0 })
        
        // 花瓣
        Path()
          .commands('M 30,5 Q 20,0 25,-5 Q 30,0 30,5')
          .fill('#6495ED')
          .position({ x: 0, y: 0 })
        
        Path()
          .commands('M 30,30 Q 20,35 25,40 Q 30,35 30,30')
          .fill('#6495ED')
          .position({ x: 0, y: 0 })
        
        Path()
          .commands('M 15,17.5 Q 5,12.5 7.5,7.5 Q 15,15 15,17.5')
          .fill('#6495ED')
          .position({ x: 0, y: 0 })
        
        Path()
          .commands('M 45,17.5 Q 55,12.5 52.5,7.5 Q 45,15 45,17.5')
          .fill('#6495ED')
          .position({ x: 0, y: 0 })
      }
      .width(50)
      .height(60)
      .position({ x: -15, y: -18 })
    } else if (this.stage === GrowthStage.WING) {
      // 鸢尾战士 - 剑鸢尾
      Column() {
        // 茎
        Rect()
          .width(8)
          .height(32)
          .fill('#4169E1')
          .position({ x: 21, y: 28 })
        
        // 叶子 - 护盾
        Path()
          .commands('M 25,28 Q 5,23 7,13 Q 25,26 25,28')
          .fill('#4169E1')
          .position({ x: 0, y: 0 })
        
        Path()
          .commands('M 25,28 Q 45,23 43,13 Q 25,26 25,28')
          .fill('#4169E1')
          .position({ x: 0, y: 0 })
        
        // 鸢尾花 - 盔甲
        Circle()
          .width(40)
          .height(40)
          .fill('#4169E1')
          .position({ x: 10, y: 0 })
        
        // 花瓣 - 护甲
        Path()
          .commands('M 30,0 Q 15,-10 20,-15 Q 30,-5 30,0')
          .fill('#6495ED')
          .position({ x: 0, y: 0 })
        
        Path()
          .commands('M 30,40 Q 15,50 20,55 Q 30,45 30,40')
          .fill('#6495ED')
          .position({ x: 0, y: 0 })
        
        Path()
          .commands('M 5,20 Q -5,10 -7.5,5 Q 5,15 5,20')
          .fill('#6495ED')
          .position({ x: 0, y: 0 })
        
        Path()
          .commands('M 55,20 Q 65,10 67.5,5 Q 55,15 55,20')
          .fill('#6495ED')
          .position({ x: 0, y: 0 })
        
        // 剑
        Rect()
          .width(4)
          .height(32)
          .fill('#C0C0C0')
          .position({ x: 35, y: 14 })
          .rotate({ angle: 45 })
      }
      .width(60)
      .height(75)
      .position({ x: -20, y: -25 })
    } else {
      // 鸢尾神 - 神圣鸢尾
      Column() {
        // 光晕
        Circle()
          .width(100)
          .height(100)
          .fill('#4169E1')
          .opacity(0.3)
          .position({ x: -30, y: -40 })
        
        // 茎 - 神圣柱子
        Rect()
          .width(12)
          .height(45)
          .fill('#4169E1')
          .position({ x: 24, y: 45 })
        
        // 叶子 - 神圣翅膀
        Path()
          .commands('M 30,45 Q 5,35 7,15 Q 30,43 30,45')
          .fill('#4169E1')
          .position({ x: 0, y: 0 })
        
        Path()
          .commands('M 30,45 Q 55,35 53,15 Q 30,43 30,45')
          .fill('#4169E1')
          .position({ x: 0, y: 0 })
        
        // 鸢尾花 - 王座
        Circle()
          .width(70)
          .height(70')
          .fill('#4169E1')
          .position({ x: 5, y: 0 })
        
        // 花瓣 - 王座装饰
        Path()
          .commands('M 35,-5 Q 15,-20 20,-30 Q 35,-10 35,-5')
          .fill('#6495ED')
          .position({ x: 0, y: 0 })
        
        Path()
          .commands('M 35,75 Q 15,90 20,100 Q 35,80 35,75')
          .fill('#6495ED')
          .position({ x: 0, y: 0 })
        
        Path()
          .commands('M -5,35 Q -20,15 -30,20 Q -10,35 -5,35')
          .fill('#6495ED')
          .position({ x: 0, y: 0 })
        
        Path()
          .commands('M 75,35 Q 90,15 100,20 Q 80,35 75,35')
          .fill('#6495ED')
          .position({ x: 0, y: 0 })
        
        // 王冠
        Path()
          .commands('M 20,10 L 30,0 L 40,10 L 35,20 L 25,20 Z')
          .fill('#FFD700')
          .position({ x: 0, y: 0 })
      }
      .width(80)
      .height(120)
      .position({ x: -30, y: -40 })
    }
  }
  
  @Builder
  drawCherryFamily() {
    // 樱花家族
    if (this.stage === GrowthStage.MOTE) {
      // 樱花种子 - 小种子
      Circle()
        .width(16)
        .height(16)
        .fill('#FFB6C1')
        .shadow({
          radius: 2,
          color: 'rgba(255, 182, 193, 0.4)',
          offsetX: 1,
          offsetY: 1
        })
    } else if (this.stage === GrowthStage.SHARD) {
      // 樱花幼苗 - 小樱花树
      Column() {
        // 茎
        Rect()
          .width(4)
          .height(14)
          .fill('#228B22')
          .position({ x: 18, y: 11 })
        
        // 叶子
        Path()
          .commands('M 20,11 Q 13,8 14,3 Q 20,9 20,11')
          .fill('#32CD32')
          .position({ x: 0, y: 0 })
        
        // 花苞
        Circle()
          .width(8)
          .height(8')
          .fill('#FFB6C1')
          .position({ x: 16, y: 2 })
      }
      .width(28)
      .height(28)
      .position({ x: -4, y: -4 })
    } else if (this.stage === GrowthStage.BEAST) {
      // 樱花青年 - 盛开的樱花树
      Column() {
        // 茎
        Rect()
          .width(6)
          .height(24)
          .fill('#228B22')
          .position({ x: 21, y: 21 })
        
        // 叶子
        Path()
          .commands('M 24,21 Q 10,17 12,7 Q 24,19 24,21')
          .fill('#32CD32')
          .position({ x: 0, y: 0 })
        
        Path()
          .commands('M 24,21 Q 38,17 36,7 Q 24,19 24,21')
          .fill('#32CD32')
          .position({ x: 0, y: 0 })
        
        // 樱花
        Circle()
          .width(30)
          .height(30')
          .fill('#FFB6C1')
          .position({ x: 15, y: 0 })
        
        // 花瓣
        Path()
          .commands('M 30,5 Q 20,0 22,-5 Q 30,0 30,5')
          .fill('#FFC0CB')
          .position({ x: 0, y: 0 })
        
        Path()
          .commands('M 30,25 Q 20,30 22,35 Q 30,30 30,25')
          .fill('#FFC0CB')
          .position({ x: 0, y: 0 })
        
        Path()
          .commands('M 12,15 Q 2,10 4,5 Q 12,13 12,15')
          .fill('#FFC0CB')
          .position({ x: 0, y: 0 })
        
        Path()
          .commands('M 48,15 Q 58,10 56,5 Q 48,13 48,15')
          .fill('#FFC0CB')
          .position({ x: 0, y: 0 })
      }
      .width(45)
      .height(55)
      .position({ x: -12.5, y: -15 })
    } else if (this.stage === GrowthStage.WING) {
      // 樱花战士 - 樱花武士
      Column() {
        // 茎
        Rect()
          .width(8)
          .height(28)
          .fill('#8B0000')
          .position({ x: 20, y: 27 })
        
        // 叶子 - 护盾
        Path()
          .commands('M 24,27 Q 5,22 7,12 Q 24,25 24,27')
          .fill('#8B0000')
          .position({ x: 0, y: 0 })
        
        Path()
          .commands('M 24,27 Q 43,22 41,12 Q 24,25 24,27')
          .fill('#8B0000')
          .position({ x: 0, y: 0 })
        
        // 樱花 - 盔甲
        Circle()
          .width(35)
          .height(35')
          .fill('#FFB6C1')
          .position({ x: 12.5, y: 0 })
        
        // 花瓣 - 护甲
        Path()
          .commands('M 30,0 Q 15,-10 17,-15 Q 30,-5 30,0')
          .fill('#FFC0CB')
          .position({ x: 0, y: 0 })
        
        Path()
          .commands('M 30,35 Q 15,45 17,50 Q 30,40 30,35')
          .fill('#FFC0CB')
          .position({ x: 0, y: 0 })
        
        Path()
          .commands('M 5,17.5 Q -5,7.5 -7.5,2.5 Q 5,12.5 5,17.5')
          .fill('#FFC0CB')
          .position({ x: 0, y: 0 })
        
        Path()
          .commands('M 55,17.5 Q 65,7.5 67.5,2.5 Q 55,12.5 55,17.5')
          .fill('#FFC0CB')
          .position({ x: 0, y: 0 })
        
        // 剑
        Rect()
          .width(4)
          .height(30)
          .fill('#C0C0C0')
          .position({ x: 32, y: 12 })
          .rotate({ angle: 45 })
      }
      .width(55)
      .height(70)
      .position({ x: -17.5, y: -22.5 })
    } else {
      // 樱花神 - 神圣樱花
      Column() {
        // 光晕
        Circle()
          .width(100)
          .height(100')
          .fill('#FFB6C1')
          .opacity(0.3)
          .position({ x: -30, y: -40 })
        
        // 茎 - 神圣柱子
        Rect()
          .width(12)
          .height(40)
          .fill('#8B0000')
          .position({ x: 24, y: 40 })
        
        // 叶子 - 神圣翅膀
        Path()
          .commands('M 30,40 Q 5,30 7,10 Q 30,38 30,40')
          .fill('#8B0000')
          .position({ x: 0, y: 0 })
        
        Path()
          .commands('M 30,40 Q 55,30 53,10 Q 30,38 30,40')
          .fill('#8B0000')
          .position({ x: 0, y: 0 })
        
        // 樱花 - 王座
        Circle()
          .width(65)
          .height(65')
          .fill('#FFB6C1')
          .position({ x: 7.5, y: 0 })
        
        // 花瓣 - 王座装饰
        Path()
          .commands('M 35,-5 Q 15,-20 17,-30 Q 35,-10 35,-5')
          .fill('#FFC0CB')
          .position({ x: 0, y: 0 })
        
        Path()
          .commands('M 35,70 Q 15,85 17,95 Q 35,75 35,70')
          .fill('#FFC0CB')
          .position({ x: 0, y: 0 })
        
        Path()
          .commands('M -2.5,32.5 Q -17.5,17.5 -22.5,7.5 Q -2.5,22.5 -2.5,32.5')
          .fill('#FFC0CB')
          .position({ x: 0, y: 0 })
        
        Path()
          .commands('M 67.5,32.5 Q 82.5,17.5 87.5,7.5 Q 67.5,22.5 67.5,32.5')
          .fill('#FFC0CB')
          .position({ x: 0, y: 0 })
        
        // 王冠
        Path()
          .commands('M 20,10 L 30,0 L 40,10 L 35,20 L 25,20 Z')
          .fill('#FFD700')
          .position({ x: 0, y: 0 })
      }
      .width(75)
      .height(110')
      .position({ x: -27.5, y: -35 })
    }
  }
}