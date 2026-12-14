import { Frontispiece } from './Frontispiece';
import type { Site } from './site';
import './landing.css';

const links = [
  ['/topics', '专题库', '按功能浏览菌种', 'M3 5h7l2 2h9v13H3Z'],
  ['/recommend', '智能推荐', '根据研究需求查找菌种', 'M9 3h6M10 3v7L4 20h16l-6-10V3M8 14h8'],
  ['/pathways', '代谢通路', '查看底物与产物关系', 'M3 3h6v6H3ZM15 15h6v6h-6ZM9 6h9v9M6 9v9h9'],
  ['/designs', '设计项目', '查看已保存的研究项目', 'M5 3h14v18H5ZM9 8h6M9 12h6M9 16h3'],
];

export function Landing({ site, navigate }: { site: Site; navigate: (path: string) => void }) {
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
    <div className="shortcuts">
      {site.links.map(key => links.find(link => link[0] === "/" + key)!).map(([path,title,description,icon]) =>
        <button key={path} onClick={() => navigate(path)}>
          <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="1.6" strokeLinejoin="round" aria-hidden="true"><path d={icon}/></svg>
          <span><strong>{title}</strong><small>{description}</small></span>
        </button>)}
    </div>
  </section>;
}
