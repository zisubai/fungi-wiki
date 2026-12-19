import { useEffect, useState } from 'react';
import { request } from '../../api';
import type { Evidence, Pathway } from '../../types';
import { SaveLink } from '../design/Reading';

export function citation(item: Evidence) {
  const doi = item.doi?.trim().replace(/^(?:https?:\/\/(?:dx\.)?doi\.org\/|doi:\s*)/i, '');
  const links = [];
  if (/^https?:\/\//i.test(item.sourceUrl)) links.push({ label: '原文', href: item.sourceUrl });
  if (doi && /^10\.\d{4,9}\/\S+$/.test(doi)) links.push({ label: 'DOI', href: 'https://doi.org/' + doi });
  if (/^\d+$/.test(item.pmid)) links.push({ label: 'PubMed', href: 'https://pubmed.ncbi.nlm.nih.gov/' + item.pmid + '/' });
  const text = [item.authors, item.title, item.journal, item.publicationYear, doi && 'DOI ' + doi,
    item.pmid && 'PMID ' + item.pmid, !doi && !item.pmid && links[0]?.href].filter(Boolean).join('. ');
  return { text, links };
}

export function uniquePapers(items: Evidence[]) {
  return Array.from(new Map(items.map(item => [item.literatureId || item.id, item])).values());
}

export function toRIS(items: Evidence[]) {
  const lines: string[] = [];
  function field(tag: string, value?: string | number | null) {
    const text = String(value ?? '').replace(/[\r\n]+/g, ' ').trim();
    if (text) lines.push(tag + '  - ' + text);
  }
  for (const item of uniquePapers(items)) {
    if (item.isTaxonomy) continue;
    const { links } = citation(item);
    const doi = links.find(link => link.label === 'DOI');
    field('TY', item.journal ? 'JOUR' : 'GEN');
    field('TI', item.title);
    for (const author of item.authors?.split(/[;；]/) ?? []) field('AU', author);
    field('JO', item.journal);
    field('PY', item.publicationYear);
    field('DO', doi?.href.slice('https://doi.org/'.length));
    if (/^\d+$/.test(item.pmid)) field('AN', item.pmid);
    field('UR', links[0]?.href);
    lines.push('ER  -', '');
  }
  return lines.join('\r\n');
}

function downloadPapers(items: Evidence[]) {
  const link = document.createElement('a');
  link.href = URL.createObjectURL(new Blob([toRIS(items)], { type: 'application/x-research-info-systems' }));
  link.download = 'fungi-wiki.ris';
  document.body.appendChild(link);
  link.click();
  link.remove();
  window.setTimeout(() => URL.revokeObjectURL(link.href), 30000);
}

function Paper({ item, highlighted }: { item: Evidence; highlighted: boolean }) {
  const [result, setResult] = useState('');
  const { text, links } = citation(item);
  async function copy() {
    try {
      await navigator.clipboard.writeText(text);
      setResult('引用已复制');
    } catch { setResult(text); }
  }
  const levels: Record<string, string> = { high: '高', medium: '中', low: '低', expert_verified: '专家已核验' };
  return <article className={highlighted ? 'activeSource' : undefined} id={'evidence-' + item.id}>
    <strong>{item.isTaxonomy && <small>分类资料 · </small>}{links[0] ? <a href={links[0].href} target="_blank" rel="noreferrer">{item.title}</a> : item.title}</strong>
    <p>{[item.authors, item.journal, item.publicationYear].filter(Boolean).join(' · ')}</p>
    {item.abstract && <details><summary>查看摘要</summary><p>{item.abstract}</p></details>}
    <p>{item.conclusion || '尚未整理结论'}</p>
    {!item.isTaxonomy && <small>证据等级 · {levels[item.evidenceLevel] || item.evidenceLevel || '未标注'}</small>}
    <div className="readingActions">
      {links.map(link => <a key={link.label} target="_blank" rel="noreferrer" href={link.href}>{link.label} ↗</a>)}
      {!links.length && <small>未提供外部链接</small>}
      <button onClick={copy}>复制引用</button>
      <SaveLink kind="evidence" targetId={item.id} />
    </div>
    {result && <p role="status">{result}</p>}
  </article>;
}

export function Sources({ items }: { items: Evidence[] }) {
  const [query, setQuery] = useState('');
  const [anchor, setAnchor] = useState(() => location.hash.slice(1).replace(/^paper-/, 'evidence-'));
  useEffect(() => {
    function followHash() { setAnchor(location.hash.slice(1).replace(/^paper-/, 'evidence-')); }
    window.addEventListener('hashchange', followHash);
    return () => window.removeEventListener('hashchange', followHash);
  }, []);
  useEffect(() => {
    if (!anchor.startsWith('evidence-')) return;
    const target = document.getElementById(anchor);
    target?.scrollIntoView?.({ block: 'center' });
  }, [items, anchor]);
  const displayed = items.filter(item => (citation(item).text + ' ' + item.conclusion).toLowerCase().includes(query.trim().toLowerCase()));
  const papers = displayed.filter(item => !item.isTaxonomy);
  const taxonomy = displayed.filter(item => item.isTaxonomy);
  return <section className="functionSection" id="papers">
    <h4>文献证据</h4>
    {items.length > 1 && <input className="paperSearch" type="search" aria-label="筛选文献" placeholder="搜索标题、作者、年份或 DOI" value={query} onChange={e => setQuery(e.target.value)} />}
    {displayed.length > 0 && <div className="readingActions">
      <small>当前显示 {uniquePapers(papers).length} 条文献记录，{papers.length} 条证据</small>
      {taxonomy.length > 0 && <small>另有 {uniquePapers(taxonomy).length} 条分类资料，仅供核对分类信息，不计入文献导出。</small>}
      {papers.length > 0 && <button type="button" onClick={() => downloadPapers(papers)}>导出当前文献（RIS）</button>}
    </div>}
    <div className="evidenceCards">{displayed.map(item => <Paper key={item.id} item={item} highlighted={anchor === 'evidence-' + item.id} />)}</div>
    {!displayed.length && <small>{items.length ? '没有匹配结果，请更换关键词。' : '暂无文献证据'}</small>}
  </section>;
}

// A shared source is a bibliographic match, not evidence of a biological link.
export function SharedSources({ items }: { items: Evidence[] }) {
  const [matches, setMatches] = useState<Pathway[]>([]);
  const [state, setState] = useState<'loading'|'ready'|'error'>('loading');
  useEffect(() => {
    let active = true;
    const urls = new Set(items.flatMap(item => citation(item).links.map(link => link.href)));
    if (!urls.size) { setState('ready'); return; }
    request<{items: Pathway[]}>('/api/pathways').then(data => {
      if (!active) return;
      setMatches(data.items.filter(path => urls.has(path.sourceUrl)));
      setState('ready');
    }).catch(() => { if (active) setState('error'); });
    return () => { active = false; };
  }, [items]);
  if (state === 'loading') return <small>正在核对文献来源…</small>;
  if (state === 'error') return <small>暂时无法核对通路来源，可以稍后再试。</small>;
  if (!matches.length) return <small>当前通路库没有与这些文献共用来源链接的条目。</small>;
  return <div className="readingActions">
    <small>引用相同来源的通路，具体关系请核对原文。</small>
    {matches.map(path => <a key={path.id} href={'/pathways?q=' + encodeURIComponent(path.name) + '#pathway-' + path.id}>{path.name}</a>)}
  </div>;
}
