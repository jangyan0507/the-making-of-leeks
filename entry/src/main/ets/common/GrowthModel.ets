/**
 * 韭菜养成记成长模型
 * 五个阶段：种子宝宝 -> 幼苗小韭 -> 壮年青韭 -> 黄金霸主 -> 韭菜皇帝
 * 靠每天的步数吸收「光能」，走够了就进化。
 */
export enum GrowthStage {
  MOTE = 0,
  SHARD = 1,
  BEAST = 2,
  WING = 3,
  LUMINARY = 4
}

export interface StageConfig {
  name: string;
  steps: number;
  color: string;
  subtitle: string;
}

export const STAGE_CONFIG: StageConfig[] = [
  { name: '种子宝宝', steps: 0, color: '#FFE082', subtitle: '圆润金黄，静待破土' },
  { name: '幼苗小韭', steps: 1000, color: '#AED581', subtitle: '背上小叶包，出发探险' },
  { name: '壮年青韭', steps: 3000, color: '#66BB6A', subtitle: '枝繁叶茂，自信挺立' },
  { name: '黄金霸主', steps: 6000, color: '#FFD54F', subtitle: '金叶聚顶，能量觉醒' },
  { name: '韭菜皇帝', steps: 10000, color: '#FFB300', subtitle: '加冕称帝，君临天下' }
];

/**
 * 根据今日步数计算当前阶段。
 * 阶段始终由「今日步数」推导，因此跨天后步数清零，自然会回到最初形态。
 */
export function getStageBySteps(steps: number): GrowthStage {
  if (steps >= 10000) {
    return GrowthStage.LUMINARY;
  }
  if (steps >= 6000) {
    return GrowthStage.WING;
  }
  if (steps >= 3000) {
    return GrowthStage.BEAST;
  }
  if (steps >= 1000) {
    return GrowthStage.SHARD;
  }
  return GrowthStage.MOTE;
}

/**
 * 当前阶段内的成长进度，取值范围 0 ~ 1。
 */
export function getStageProgress(steps: number, stage: GrowthStage): number {
  if (stage >= GrowthStage.LUMINARY) {
    return 1;
  }
  const current: StageConfig = STAGE_CONFIG[stage];
  const next: StageConfig = STAGE_CONFIG[stage + 1];
  const span: number = next.steps - current.steps;
  if (span <= 0) {
    return 1;
  }
  const value: number = (steps - current.steps) / span;
  if (value < 0) {
    return 0;
  }
  if (value > 1) {
    return 1;
  }
  return value;
}

/**
 * 距离下一阶段还需要多少步；已是最终形态时返回 0。
 */
export function getStepsToNext(steps: number, stage: GrowthStage): number {
  if (stage >= GrowthStage.LUMINARY) {
    return 0;
  }
  const remain: number = STAGE_CONFIG[stage + 1].steps - steps;
  return remain > 0 ? remain : 0;
}

/**
 * 每个阶段的点击互动台词，每阶段随机三条。
 */
const STAGE_VOICE: string[][] = [
  // 种子宝宝：圆滚滚的小种子，奶音撒娇
  ['我还是颗小种子，要慢慢长大~', '主人牵我走走嘛！', '咦？外面的世界好新奇！'],
  // 幼苗小韭：背上小叶包，出发探险
  ['背上小包，探险去咯！', '今天的路好长，扶我一把~', '等我长大，就挺直腰板！'],
  // 壮年青韭：四叶挺立，叉腰自信
  ['壮年的我，元气满满！', '叉腰站立，谁与争锋~', '叶子多，底气足！'],
  // 黄金霸主：金叶聚顶，能量光圈
  ['金光闪闪，力量觉醒！', '黄金加身，势不可挡！', '再走几步，朕就称帝了！'],
  // 韭菜皇帝：王冠披风，君临天下
  ['朕的韭菜帝国万岁！', '爱卿平身，随朕散步~', '加冕啦！普天同庆！']
];

/**
 * 随机获取当前阶段的一句互动台词。
 */
export function getStageVoice(stage: GrowthStage): string {
  const index: number = Math.min(Math.max(Math.round(stage), 0), STAGE_VOICE.length - 1);
  const lines: string[] = STAGE_VOICE[index];
  return lines[Math.floor(Math.random() * lines.length)];
}

/**
 * 今日日期键，例如 2026-12-09。
 */export function getTodayKey(): string {
  const now: Date = new Date();
  const month: number = now.getMonth() + 1;
  const day: number = now.getDate();
  return `${now.getFullYear()}-${month}-${day}`;
}
