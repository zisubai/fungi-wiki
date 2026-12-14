import { useEffect, useState } from 'react';
import { request } from '../../api';
import type { Evidence, Pathway, Species } from '../../types';
import { projectLink } from '../design/legacyReading';

export function ReadingLinks({ species, papers }: {species: Species; papers: Evidence[]}) {
  const [paths, setPaths] = useState<Pathway[]>([]);
  useEffect(() => {
    let current = true;
    request<{items: Pathway[]}>('/api/pathways').then(data => {
      if (current) setPaths(data.items ?? []);
    }).catch(() => {});
    return () => { current = false; };
  }, []);
  useEffect(() => {
    if (window.location.hash.startsWith('#paper-')) {
      document.getElementById(window.location.hash.slice(1))?.scrollIntoView?.();
    }
  }, [papers]);
  const mentions = paths.filter(path => papers.some(paper =>
    (paper.title + ' ' + paper.conclusion).includes(path.name.replace(/途径$/, ''))));
  return <nav className="readingLinks" aria-label="相关资料">
    <a href="#papers">文献证据 ({papers.length})</a>
    <a href="/pathways">浏览通路库</a>
    <a href={projectLink(species.latinName, '/species/' + encodeURIComponent(species.slug || species.id))}>加入项目</a>
    {!!mentions.length && <div>文献提及 {mentions.map(path =>
      <a key={path.id} href={'/pathways?q=' + encodeURIComponent(path.name)}>{path.name} ↗ </a>)}</div>}
  </nav>;
}

export function Paper({ item, slug }: {item: Evidence; slug: string}) {
  const doi = item.doi?.trim().replace(/^(?:https?:\/\/(?:dx\.)?doi\.org\/|doi:\s*)/i, '');
  const pmid = item.pmid?.trim();
  const source = /^https?:\/\//i.test(item.sourceUrl) && item.sourceUrl;
  const citation = [item.authors, item.title, item.journal, item.publicationYear, doi && 'DOI ' + doi, pmid && 'PMID ' + pmid, source].filter(Boolean).join('. ');
  const [copy, setCopy] = useState('');
  async function copyCitation() {
    try { await navigator.clipboard.writeText(citation); setCopy('已复制'); }
    catch { setCopy('请手动复制'); }
  }
  return <article id={'paper-' + item.id}>
    <strong>{source ? <a href={source} target="_blank" rel="noreferrer">{item.title}</a> : item.title}</strong>
    <p>{[item.authors, item.journal, item.publicationYear].filter(Boolean).join(' · ')}</p>
    <p>{item.conclusion || '暂无结论摘要'}</p>
    <small>证据等级：{item.evidenceLevel}</small>
    <div className="readingLinks">
      {doi && /^10\.\d+\/\S+$/.test(doi) && <a href={'https://doi.org/' + encodeURI(doi).replace(/#/g,'%23').replace(/\?/g,'%3F')} target="_blank" rel="noreferrer">DOI ↗</a>}
      {pmid && /^\d+$/.test(pmid) && <a href={'https://pubmed.ncbi.nlm.nih.gov/' + pmid + '/'} target="_blank" rel="noreferrer">PubMed ↗</a>}
      <button type="button" onClick={copyCitation}>{copy || '复制引用'}</button>
      <a href={projectLink(item.title, '/species/' + encodeURIComponent(slug) + '#paper-' + item.id)}>加入项目</a>
    </div>
    {copy === '请手动复制' && <p>{citation}</p>}
  </article>;
}
