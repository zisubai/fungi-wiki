import { useEffect, useState } from 'react';
import { Frontispiece } from './Frontispiece';
import type { Site } from './site';
import './landing.css';

const metrics = [
  ['species', '收录菌种', 'M22 12a10 10 0 1 1-20 0 10 10 0 1 1 20 0M6 10a2 2 0 1 0 4 0 2 2 0 1 0-4 0M13 15a2 2 0 1 0 4 0 2 2 0 1 0-4 0M15 7h.1M9 16h.1M18 10h.1'],
  ['functions', '功能分类', 'M3 3h7v7H3zM14 3h7v7h-7zM3 14h7v7H3zM14 14h7v7h-7z'],
  ['evidences', '文献证据', 'M12 6Q7 3 2 5v14q5-2 10 1 5-3 10-1V5q-5-2-10 1v14M5 9l4 .5M5 13l4 .5M15 9.5l4-.5M15 13.5l4-.5'],
  ['pathways', '代谢通路', 'M3 4h6v6H3zM15 14h6v6h-6zM9 7h6q3 0 3 3v4M6 10v4q0 3 3 3h6'],
] as const;

type Stats = Record<typeof metrics[number][0], number>;
type Props = { site: Site; navigate: (path: string) => void; request: (path: string) => Promise<Stats> };

export function Landing({ site, navigate, request }: Props) {
  const [stats, setStats] = useState<Stats>();
  useEffect(() => {
    let active = true;
    request('/api/site/stats').then(data => {
      if (active) setStats(data);
    }).catch(() => { /* Keep the homepage usable if statistics are unavailable. */ });
    return () => { active = false; };
  }, [request]);

  return <section className={site.reverse ? 'landing reverse' : 'landing'} style={{ '--theme': site.color } as React.CSSProperties}>
    <div className="welcome">
      <div>
        <button className="topicLink" onClick={() => navigate('/topics')}><span>专题</span> 功能菌专题库　→</button>
        <h1>{site.title}<span>{site.accent}</span></h1>
        <div className="highlights">菌种档案<i/>功能分类<i/>文献证据</div>
        <p>{site.description}</p>
        <a href="#catalog" onClick={(event) => {
          event.preventDefault();
          document.getElementById('catalog')?.scrollIntoView();
          document.querySelector<HTMLInputElement>('#species-search input')?.focus({ preventScroll: true });
        }}>{site.button}</a>
      </div>
      {site.art ? <img className="labArt" src={site.art} alt="" /> : <Frontispiece />}
    </div>
    <dl className="catalogStats" aria-label="知识库数据概览">
      {metrics.map(([key, label, icon]) =>
        <div key={key}>
          <dt>
            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="1.6" strokeLinejoin="round" strokeLinecap="round" aria-hidden="true"><path d={icon}/></svg>
            {label}
          </dt>
          <dd>{stats?.[key]?.toLocaleString('zh-CN') ?? '—'}</dd>
        </div>)}
    </dl>
  </section>;
}
