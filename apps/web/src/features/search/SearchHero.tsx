import type { FormEvent } from 'react';
import type { FunctionTag, SearchFilters } from '../../types';

type Props = {
  routeSlug: string;
  query: string;
  loading: boolean;
  filters: SearchFilters;
  functionTags: FunctionTag[];
  onBack: () => void;
  onQueryChange: (value: string) => void;
  onFiltersChange: (filters: SearchFilters) => void;
  onSubmit: (event: FormEvent<HTMLFormElement>) => void;
};

export function SearchHero({ routeSlug, query, loading, filters, functionTags, onBack, onQueryChange, onFiltersChange, onSubmit }: Props) {
  return <>
    <section className="hero" id="catalog">
      {routeSlug && <button className="backLink" onClick={onBack}>← 返回菌种列表</button>}
      <h2>菌种检索</h2>
      <form className="searchBox" id="species-search" onSubmit={onSubmit}>
        <svg width="21" height="21" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" aria-hidden="true">
          <circle cx="10" cy="10" r="7" /><path d="m15 15 6 6" />
        </svg>
        <input aria-label="搜索菌种" value={query} onChange={(e) => onQueryChange(e.target.value)} placeholder="搜索菌种、功能或应用场景" />
        <button disabled={loading}>{loading ? '搜索中…' : '搜索'}</button>
      </form>
      <div className="paperFilters">
        <select form="species-search" aria-label="文献收录情况" value={filters.papers}
          onChange={e => onFiltersChange({ ...filters, papers: e.target.value, paperQuery: ['without', 'taxonomy'].includes(e.target.value) ? '' : filters.paperQuery })}>
          <option value="">全部条目</option>
          <option value="with">有关联文献</option>
          <option value="without">暂无关联文献</option>
          <option value="taxonomy">仅有分类资料</option>
        </select>
        <input type="search" form="species-search" maxLength={500} aria-label="文献关键词"
          placeholder="论文标题、作者、期刊、年份或 DOI" disabled={['without', 'taxonomy'].includes(filters.papers)}
          value={filters.paperQuery} onChange={e => onFiltersChange({ ...filters, paperQuery: e.target.value })} />
      </div>
    </section>
    <details className="filterPanel" open={!window.matchMedia?.('(max-width: 960px)').matches}>
      <summary>
        <svg aria-hidden="true" width="19" height="19" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2">
          <path d="M3 7h4m5 0h9M3 17h10m5 0h3"/><circle cx="9.5" cy="7" r="2.5"/><circle cx="15.5" cy="17" r="2.5"/>
        </svg>
        筛选条件
      </summary>
      <div className="filterGrid">
      <label><span>功能标签</span><select form="species-search" value={filters.functionTag} onChange={(e) => onFiltersChange({ ...filters, functionTag: e.target.value })}><option value="">全部功能</option>{functionTags.map((tag) => <option key={tag.id} value={tag.code}>{tag.name}</option>)}</select></label>
      <label><span>适宜温度 °C</span><input form="species-search" type="number" step="0.1" value={filters.temperature} onChange={(e) => onFiltersChange({ ...filters, temperature: e.target.value })} placeholder="例如 30" /></label>
      <label><span>适宜 pH</span><input form="species-search" type="number" min="0" max="14" step="0.1" value={filters.ph} onChange={(e) => onFiltersChange({ ...filters, ph: e.target.value })} placeholder="例如 7.0" /></label>
      <label><span>安全等级</span><select form="species-search" value={filters.safetyLevel} onChange={(e) => onFiltersChange({ ...filters, safetyLevel: e.target.value })}><option value="">全部等级</option>{['BSL-1', 'BSL-2', 'BSL-3', 'BSL-4'].map((level) => <option key={level} value={level}>{level}</option>)}</select></label>
      <label><span>来源环境</span><input form="species-search" value={filters.sourceEnvironment} onChange={(e) => onFiltersChange({ ...filters, sourceEnvironment: e.target.value })} placeholder="土壤、海洋、食品…" /></label>
    </div>
      <button form="species-search" disabled={loading}>应用筛选</button>
    </details>
  </>;
}
