import { SaveLink } from '../design/Reading';
import { FormEvent, useEffect, useMemo, useState } from 'react';
import { request } from '../../api';
import type { Pathway } from '../../types';

export function PathwayLibrary(){
  const [initialQuery] = useState(() => new URLSearchParams(window.location.search).get('q')?.trim() || '');
  const[items,setItems]=useState<Pathway[]>([]);const[query,setQuery]=useState(initialQuery);const[appliedQuery,setAppliedQuery]=useState('');const[category,setCategory]=useState('');const[expanded,setExpanded]=useState('');const[error,setError]=useState('');const[loading,setLoading]=useState(true);
  async function load(q=''){setLoading(true);setError('');try{const data=await request<{items:Pathway[]}>(`/api/pathways${q?`?q=${encodeURIComponent(q)}`:''}`);setItems(data.items);setAppliedQuery(q)}catch(cause){setError(cause instanceof Error?cause.message:'通路加载失败')}finally{setLoading(false)}}
  useEffect(() => { void load(initialQuery); }, [initialQuery]);
  useEffect(() => {
    const match = items.find(item => '#pathway-' + item.id === location.hash);
    if (match) {
      setExpanded(match.id);
      document.getElementById('pathway-' + match.id)?.scrollIntoView?.();
    }
  }, [items]);
  const categories=useMemo(()=>[...new Set(items.map(item=>item.category||'未分类'))].sort(),[items]);
  const visible=useMemo(()=>category?items.filter(item=>(item.category||'未分类')===category):items,[items,category]);
  function search(value: string) {
    const q = value.trim();
    const url = new URL(window.location.href);
    url.hash = '';
    if (q) url.searchParams.set('q', q);
    else url.searchParams.delete('q');
    window.history.replaceState(window.history.state, '', url);
    setQuery(q);
    setCategory('');
    setExpanded('');
    void load(q);
  }
  function submit(event: FormEvent) {
    event.preventDefault();
    search(query);
  }
  function reset() { search(''); }
  const example = !loading && !error && !category && query === appliedQuery
    ? items.find(item => item.inputCompounds.length && item.outputCompounds.length)
    : undefined;
  return <section className="pathwayLibrary">
    {example && <details className="readingExample">
      <summary>第一次看？用「{example.name}」读懂通路图</summary>
      <p>从左往右读。左边列出参与变化的物质，右边列出变化后产生的物质。</p>
      <p>在这条通路中，主要输入包括<strong>{example.inputCompounds.join('、')}</strong>，主要输出包括<strong>{example.outputCompounds.join('、')}</strong>。</p>
      <p>箭头概括了整个过程，可能包含多个步骤。单凭这张图无法判断某个菌种是否具备这条通路。</p>
      <button type="button" onClick={() => {
        setExpanded(example.id);
        document.getElementById('pathway-' + example.id)?.scrollIntoView?.({ block: 'start' });
      }}>查看这条通路的证据与来源 ↓</button>
    </details>}
    <form className="pathwaySearch" onSubmit={submit}><div className="pathwaySearchInput"><span aria-hidden="true">⌕</span><input aria-label="搜索代谢通路" placeholder="输入通路名或物质名，如葡萄糖" value={query} onChange={event=>setQuery(event.target.value)}/>{query&&<button type="button" aria-label="清空搜索词" onClick={()=>setQuery('')}>×</button>}</div><button disabled={loading}>{loading?'搜索中…':'搜索通路'}</button></form>{error&&<div className="message error">{error}</div>}<div className="pathwayToolbar"><div className="categoryFilters"><button className={!category?'active':''} onClick={()=>setCategory('')}>全部</button>{categories.map(item=><button className={category===item?'active':''} key={item} onClick={()=>setCategory(item)}>{item}</button>)}</div><span>{loading?'正在加载':`找到 ${visible.length} 条通路`}</span></div>{appliedQuery&&<div className="activePathwayQuery">“{appliedQuery}”的搜索结果 <button onClick={reset}>查看全部</button></div>}<div className="pathwayCards">{visible.map(item=>{const open=expanded===item.id;return <article className={`panel ${open?'expanded':''}`} key={item.id} id={"pathway-" + item.id}><button className="pathwayCardMain" aria-expanded={open} onClick={()=>setExpanded(open?'':item.id)}><div className="pathwayHeading"><div><small>{item.category||'未分类'} · {item.code}</small><h2>{item.name}</h2></div>{item.externalDatabase&&<span>{item.externalDatabase} {item.externalId}</span>}</div><p>{item.description||'暂无通路描述。'}</p><div className="compoundFlow"><span><small>主要输入</small>{item.inputCompounds.join('、')||'待补充'}</span><b>→</b><span><small>主要输出</small>{item.outputCompounds.join('、')||'待补充'}</span></div><em>{open?'收起详情':'查看证据与来源'}</em></button>{open&&<div className="pathwayDetails">{item.evidenceSummary?<p><strong>证据说明</strong>{item.evidenceSummary}</p>:<p><strong>证据说明</strong>暂无证据摘要，请谨慎用于设计判断。</p>}<SaveLink kind="pathway" targetId={item.id} /> {/^(https?):\/\//i.test(item.sourceUrl)&&<a href={item.sourceUrl} target="_blank" rel="noreferrer">打开 {item.externalDatabase||'外部'} 来源 ↗</a>}</div>}</article>})}{!loading&&!visible.length&&<div className="panel empty pathwayEmpty"><strong>没有找到匹配通路</strong><span>试试缩短关键词，或换一个物质名称。</span><button onClick={reset}>清除筛选</button></div>}{loading&&<div className="panel pathwaySkeleton">正在整理通路数据…</div>}</div></section>}
