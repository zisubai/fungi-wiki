import { brandName } from './index';

export const labels: Record<string, string> = {
  search: '菌种检索', recommend: '智能推荐', pathways: '代谢通路', designs: '设计项目', topics: '专题库',
};

export const defaults = {
  brand: brandName, title: '微生物', accent: '百科',
  description: '按中文名、拉丁名或功能查找菌种，\n对比菌种特征，查阅原始研究。',
  button: '开始检索', color: '#087653', logo: '', art: '', reverse: false,
  nav: Object.keys(labels), links: ['topics', 'recommend', 'pathways', 'designs'], featured: [] as string[],
};

export type Site = typeof defaults;
