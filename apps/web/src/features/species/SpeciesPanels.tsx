import { SharedSources, Sources, uniquePapers } from './Sources';
import { SaveLink } from '../design/Reading';
import type { ApplicationCase, CultureCondition, Evidence, Species, SpeciesAlias, SpeciesComparison, SpeciesFunction, SpeciesProfile } from '../../types';

type ListProps = { items: Species[]; selectedId?: string; loading: boolean; submittedQuery: string; activeFilterCount: number; page: number; pageSize: number; total: number; sort: string; compareIds: string[]; onReset: () => void; onSort: (sort: string) => void; onPage: (page: number) => void; onSelect: (slug: string) => void; onToggleCompare: (slug: string) => void; onCompare: () => void };

export function SpeciesListPanel(props: ListProps) {
  const { items, selectedId, loading, submittedQuery, activeFilterCount, page, pageSize, total, sort, compareIds, onReset, onSort, onPage, onSelect, onToggleCompare, onCompare } = props;
  return <section className="panel listPanel">
    <div className="panelTitle"><div><h2>菌种列表</h2><p>{submittedQuery || activeFilterCount ? `${submittedQuery ? `关键词“${submittedQuery}” · ` : ''}${activeFilterCount} 个筛选条件` : `共 ${total} 条记录`}</p></div><button className="ghost" onClick={onReset}>重置</button></div>
    <div className="resultControls"><span>第 {page} / {Math.max(1, Math.ceil(total / pageSize))} 页</span><div><button className="ghost" disabled={compareIds.length < 2} onClick={onCompare}>对比已选 {compareIds.length} 项</button><select aria-label="结果排序" value={sort} onChange={(e) => onSort(e.target.value)}><option value="relevance">相关度优先</option><option value="updated">最近更新</option><option value="name">拉丁名 A–Z</option><option value="papers">关联文献最多</option><option value="quality">资料完整度优先</option><option value="oldest">最早更新</option></select></div></div>
    <div className="speciesList">{items.map((item) => <div className="speciesRow" key={item.id}><label className="compareToggle" title="加入对比"><input type="checkbox" aria-label={`对比 ${item.latinName}`} checked={compareIds.includes(item.slug || item.id)} disabled={!compareIds.includes(item.slug || item.id) && compareIds.length >= 3} onChange={() => onToggleCompare(item.slug || item.id)} /></label><button className={`speciesItem ${selectedId === item.id ? 'selected' : ''}`} onClick={() => onSelect(item.slug || item.id)}><span><strong>{item.latinName}</strong><small>{item.chineseName || item.slug}</small>
        {item.paperCount != null && <small className={item.paperCount ? 'paperCount' : 'paperMissing'}>
          {item.paperCount ? `${item.paperCount} 篇关联文献` : item.taxonomyCount ? '仅有分类资料' : '本站暂无关联文献'}
        </small>}</span><em>{item.summary?.startsWith('基础百科 · ') ? '基础百科' : item.safetyLevel || '未标注'}</em></button></div>)}{!items.length && !loading && <div className="empty">{submittedQuery || activeFilterCount ? '没有匹配的菌种，请尝试其他关键词或重置筛选。' : '暂无已发布的菌种。'}</div>}</div>
    {total > pageSize && <nav className="pagination"><button disabled={page <= 1 || loading} onClick={() => onPage(page - 1)}>上一页</button><span>{(page - 1) * pageSize + 1}–{Math.min(page * pageSize, total)} / {total}</span><button disabled={page * pageSize >= total || loading} onClick={() => onPage(page + 1)}>下一页</button></nav>}
  </section>;
}

export function SpeciesComparisonPanel({ items, loading, onClose }: { items: SpeciesComparison[]; loading: boolean; onClose: () => void }) {
  if (!loading && !items.length) return null;
  const range = (min: number | null, max: number | null, unit = '') => min == null && max == null ? '-' : `${min ?? '-'}–${max ?? '-'}${unit}`;
  return <section className="panel comparisonPanel"><div className="panelTitle"><div><h2>菌种对比</h2><p>对比已发布菌种的关键选型指标</p></div><button className="ghost" onClick={onClose}>关闭对比</button></div>{loading ? <div className="empty">对比数据加载中...</div> : <div className="comparisonTable"><table><thead><tr><th>对比项</th>{items.map((item) => <th key={item.id}>{item.latinName}<small>{item.chineseName}</small></th>)}</tr></thead><tbody><tr><th>安全等级</th>{items.map((item) => <td key={item.id}>{item.safetyLevel || '-'}</td>)}</tr><tr><th>资料完整度</th>{items.map((item) => <td key={item.id}>{item.dataQualityScore} 分</td>)}</tr><tr><th>功能标签</th>{items.map((item) => <td key={item.id}>{item.functionTags.join('、') || '-'}</td>)}</tr><tr><th>温度范围</th>{items.map((item) => <td key={item.id}>{range(item.temperatureMin, item.temperatureMax, ' °C')}</td>)}</tr><tr><th>pH 范围</th>{items.map((item) => <td key={item.id}>{range(item.phMin, item.phMax)}</td>)}</tr><tr><th>文献证据</th>{items.map((item) => <td key={item.id}>{item.evidenceCount} 条</td>)}</tr><tr><th>来源环境</th>{items.map((item) => <td key={item.id}>{item.sourceEnvironment || '-'}</td>)}</tr></tbody></table></div>}</section>;
}

type DetailProps = { selected: Species | null; profile?:SpeciesProfile|null; detailLoading: boolean; routeSlug: string; aliases: SpeciesAlias[]; functions: SpeciesFunction[]; conditions: CultureCondition[]; evidences: Evidence[]; applicationCases?: ApplicationCase[]; onClose?: () => void };

export function SpeciesDetailPanel({ selected, profile, detailLoading, routeSlug, aliases, functions, conditions, evidences, applicationCases = [], onClose }: DetailProps) {
  return <section className="panel detailPanel"><div className="panelTitle"><div><h2>菌种详情</h2><p>{detailLoading ? '详情加载中...' : routeSlug ? `直达详情页：/species/${routeSlug}` : '菌种完整资料'}</p></div>{onClose && <button className="detailClose" onClick={onClose} aria-label="关闭菌种详情">×<span>关闭</span></button>}</div>
    {selected ? <article className="detail"><div className="titleRow"><div><h3>{selected.latinName}</h3><p>{selected.chineseName || '暂无中文名'}</p></div><div className="detailBadges"><span className="badge">{selected.summary?.startsWith('基础百科 · ') ? '基础百科' : selected.safetyLevel || '未标注'}</span>{profile?.curatedLevel==='featured'&&<span className="featuredBadge">精品条目</span>}</div></div><div className="readingActions">
        <a href="#papers">查看来源（{uniquePapers(evidences).length}）</a>
        <SaveLink kind="species" targetId={selected.id} />
        <a href="/pathways" target="_blank" rel="noopener" referrerPolicy="same-origin">查阅通路库 ↗</a>
      </div>
      <SharedSources key={selected.id} items={evidences} />
      <CatalogSummary summary={selected.summary || ''} />
      {profile&&<section className="profileSections"><h4>百科档案</h4><div><article><strong>分类与命名</strong><p>{profile.taxonomySummary}</p></article><article><strong>形态特征</strong><p>{profile.morphology}</p></article><article><strong>生理与代谢</strong><p>{profile.physiology}</p></article><article><strong>生态与分布</strong><p>{profile.ecology}</p></article><article><strong>研究与产业价值</strong><p>{profile.researchValue}</p></article><article className="safetyProfile"><strong>安全与使用边界</strong><p>{profile.safetyNotes}</p></article></div>{profile.genomeUrl&&<a className="genomeLink" href={profile.genomeUrl} target="_blank" rel="noreferrer">查看 NCBI 分类与基因组资源 ↗</a>}<small>精品内容最近核验：{profile.reviewedAt?new Date(profile.reviewedAt).toLocaleDateString():'待专家复核'}</small></section>}
      {aliases.length > 0 && <section className="aliasSection"><strong>别名与同义词</strong><div>{aliases.map((alias) => <span key={alias.id}>{alias.name}</span>)}</div></section>}
      <section className="functionSection"><h4>功能与验证信息</h4><div className="functionEvidenceList">{functions.map(item=><article key={item.functionTagId}><div><strong>{item.functionTagName}</strong>{item.confidenceScore!=null&&<span>可信度 {Math.round(item.confidenceScore)} / 100</span>}</div>{item.description&&<p>{item.description}</p>}<small>{[item.functionStrength&&`强度：${item.functionStrength}`,item.verificationMethod&&`验证：${item.verificationMethod}`,item.applicableEnvironment&&`环境：${item.applicableEnvironment}`].filter(Boolean).join(' · ')||'详细验证信息待补充'}</small></article>)}{!functions.length&&<small>暂无已关联功能</small>}</div></section>
      <section className="functionSection"><h4>培养条件</h4>{conditions.map((item) => <div className="conditionCard" key={item.id}><strong>{item.mediumName || '未指定培养基'}</strong><span>温度：{item.temperatureMin ?? '-'}–{item.temperatureMax ?? '-'} °C</span><span>pH：{item.phMin ?? '-'}–{item.phMax ?? '-'}</span><span>盐度：{item.salinityMin ?? '-'}–{item.salinityMax ?? '-'} g/L</span><span>氧需求：{item.oxygenRequirement || '-'}</span><span>时间：{item.cultureTime || '-'}</span></div>)}{!conditions.length && <small>暂无培养条件</small>}</section>
      <Sources key={selected.id} items={evidences} />
      <section className="functionSection"><h4>应用案例</h4><div className="applicationCases">{applicationCases.map((item) => <article key={item.id}><div><strong>{item.scenario}</strong><span>{item.industry}{item.maturityLevel ? ` · ${item.maturityLevel}` : ''}</span></div>{item.problem && <p><b>问题：</b>{item.problem}</p>}{item.solution && <p><b>方案：</b>{item.solution}</p>}{item.resultSummary && <p><b>结果：</b>{item.resultSummary}</p>}{item.source && <small>来源：{item.source}</small>}</article>)}</div>{!applicationCases.length && <small>暂无应用案例</small>}</section>
      <dl><div><dt>Slug</dt><dd>{selected.slug}</dd></div><div><dt>菌株编号</dt><dd>{selected.strainNumber || '-'}</dd></div><div><dt>菌种类型</dt><dd>{{ bacteria: '细菌', fungi: '真菌', archaea: '古菌', virus: '病毒', other: '其他' }[selected.organismType || 'bacteria']}</dd></div><div><dt>来源环境</dt><dd>{selected.sourceEnvironment || '-'}</dd></div><div><dt>模式菌 / 底盘菌</dt><dd>{selected.isModelOrganism ? '是' : '否'}</dd></div><div><dt>资料完整度</dt><dd>{selected.dataQualityScore} 分（不代表证据强度）</dd></div><div><dt>更新时间</dt><dd>{new Date(selected.updatedAt).toLocaleString()}</dd></div></dl>
    </article> : <div className="empty">请选择一个菌种查看详情。</div>}
  </section>;
}

export function CatalogSummary({summary}: {summary:string}) {
  if (!summary.startsWith('基础百科 · ')) return <p className="description">{summary || '暂无摘要。'}</p>;
  const [intro, classification, ...links] = summary.split('\n');
  return <section className="functionSection">
    <p>{intro.slice('基础百科 · '.length)}</p>
    <p className="description">{classification}</p>
    <h4>分类来源与参考文献</h4>
    <div className="readingLinks" style={{overflowWrap:'anywhere'}}>
      {links.map(url => {
        const label = url.startsWith('https://doi.org/10.15156/BIO/SH') ? 'UNITE'
          : url.startsWith('https://www.ncbi.nlm.nih.gov/Taxonomy/') ? 'NCBI Taxonomy'
          : url.startsWith('https://www.inaturalist.org/taxa/') ? 'iNaturalist 物种与观察分布'
          : url.startsWith('https://doi.org/') ? url.slice(16) : '';
        return label && <a key={url} href={url} target="_blank" rel="noreferrer">{label} ↗</a>;
      })}
    </div>
    <small>仅收录分类资料。安全性和功能尚未核实。</small>
  </section>;
}
