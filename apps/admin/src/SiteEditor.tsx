import { useEffect, useRef, useState } from 'react';
import { defaults, labels, type Site } from '../../../packages/ui/src/site';
import { Landing } from '../../../packages/ui/src/Landing';
import { request } from './api';
import './editor.css';

type Version = { id: number; published: boolean; author: string | null; createdAt: string };
type State = {
  history: Version[];
  content: Site | null;
  publishedId: number | null;
  nextBefore: number | null;
};
const path = '/api/admin/site';
const tabs = ['文字', '图片与主题', '布局', '历史'];
const fields = [
  ['brand', '网站名称', 22], ['title', '首页标题', 20], ['accent', '强调文字', 12],
  ['description', '首页介绍', 180], ['button', '检索按钮', 12],
] as const;

export function SiteEditor({ canPublish, onDirty }: { canPublish: boolean; onDirty: (dirty: boolean) => void }) {
  const [site, setSite] = useState(defaults);
  const [state, setState] = useState<State>();
  const [tab, setTab] = useState(0);
  const [message, setMessage] = useState('');
  const [busy, setBusy] = useState(false);
  const [keyword, setKeyword] = useState('');
  const [matches, setMatches] = useState<{slug: string; latinName: string; chineseName: string}[]>([]);
  const upload = useRef<HTMLInputElement>(null);
  const base = state?.history[0]?.id ?? 0;
  const liveId = state?.publishedId ?? state?.history.find(v => v.published)?.id;
  const dirty = (Object.keys(defaults) as (keyof Site)[]).some(key =>
    JSON.stringify((state?.content ?? defaults)[key]) !== JSON.stringify(site[key]));

  useEffect(() => { onDirty(dirty); }, [dirty, onDirty]);

  async function run(work: () => Promise<void>) {
    setBusy(true);
    setMessage('');
    try { await work(); }
    catch (error) { setMessage(error instanceof Error ? error.message : '操作失败'); }
    finally { setBusy(false); }
  }

  async function load() {
    const next = await request<State>(path);
    setState(next);
    setSite(next.content ?? defaults);
  }
  useEffect(() => { void run(load); }, []);
  useEffect(() => {
    if (!dirty) return;
    const warn = (e: BeforeUnloadEvent) => e.preventDefault();
    window.addEventListener('beforeunload', warn);
    return () => window.removeEventListener('beforeunload', warn);
  }, [dirty]);

  async function loadMore() {
    if (!state?.nextBefore) return;
    const page = await request<State>(path + '?before=' + state.nextBefore);
    setState({ ...state, history: [...state.history, ...page.history], nextBefore: page.nextBefore });
  }

  function change(update: Partial<Site>) {
    setSite(old => ({ ...old, ...update }));
    setMessage('');
  }

  async function save(publish: boolean, content = site) {
    if (publish && !window.confirm('将当前预览发布到用户端？')) return;
    await run(async () => {
      const result = await request<{ removedFeatured: number }>(path, {
        method: 'POST', body: JSON.stringify({ publish, base, content }),
      });
      await load();
      const saved = publish ? '已发布，切换至用户端即可查看' : '草稿已保存，用户端保持原样';
      setMessage(result.removedFeatured ? saved + '。已移除失效推荐 ' + result.removedFeatured + ' 项' : saved);
    });
  }

  function image(key: 'logo' | 'art', file?: File) {
    if (!file) return;
    const limit = key === 'logo' ? 96 : 600;
    if (!['image/png','image/jpeg'].includes(file.type) || file.size > limit * 1024) {
      setMessage('请使用不超过 ' + limit + ' KB 的 PNG 或 JPEG 图片');
      return;
    }
    const reader = new FileReader();
    reader.onload = () => change({ [key]: reader.result });
    reader.onerror = () => setMessage('无法读取图片');
    reader.readAsDataURL(file);
  }

  function backup() {
    const url = URL.createObjectURL(new Blob([JSON.stringify(site)], { type: 'application/json' }));
    const link = document.createElement('a');
    link.href = url;
    link.download = 'fungi-home-' + base + '.json';
    link.click();
    URL.revokeObjectURL(url);
  }

  async function search() {
    setMatches([]);
    await run(async () => {
      const result = await request<{items: typeof matches}>('/api/search?limit=8&q=' + encodeURIComponent(keyword.trim()));
      setMatches(result.items);
      if (!result.items.length) setMessage('未找到匹配的已发布菌种');
    });
  }

  function order(key: 'links' | 'nav', index: number, step: number) {
    const next = [...site[key]];
    next.splice(index + step, 0, ...next.splice(index, 1));
    change({ [key]: next });
  }

  return <section className="studio">
    <header>
      <div><h1>网站装修</h1><small>{liveId ? '线上版本 V' + liveId : '线上使用默认首页'} · {dirty ? '有未保存修改' : base ? '正在编辑 V' + base : '默认配置'}</small></div>
      <div>
        <button disabled={!state || busy} onClick={() => void save(false)}>保存草稿</button>
        {canPublish && <button className="publish" disabled={!state || busy} onClick={() => void save(true)}>发布首页</button>}
      </div>
    </header>
    {message && <p role="status">{message}</p>}
    {!state ? <button disabled={busy} onClick={() => void run(load)}>{busy ? '正在读取…' : '重新加载'}</button> :
    <div className="workbench">
      <fieldset disabled={busy}>
        <nav>{tabs.map((name, i) => <button key={name} aria-pressed={tab === i} onClick={() => setTab(i)}>{name}</button>)}</nav>
        {tab === 0 && fields.map(([key,name,max]) => <label key={key}>{name}
          {key === 'description'
            ? <textarea id={key} rows={4} maxLength={max} value={site[key]} onChange={e => change({ [key]: e.target.value })} />
            : <input id={key} maxLength={max} value={site[key]} onChange={e => change({ [key]: e.target.value })} />}
        </label>)}
        {tab === 1 && <>
          <label>主题色 {site.color}<input type="color" value={site.color} onChange={e => change({color:e.target.value})}/></label>
          <button onClick={() => change({color:defaults.color})}>恢复默认绿</button>
          {(['logo','art'] as const).map(key => <div key={key}>
            <label>{key === 'logo' ? '网站图标 · 96 KB' : '首页插图 · 600 KB'}<input type="file" accept="image/png,image/jpeg" onChange={e => {image(key,e.target.files?.[0]); e.target.value='';}}/></label>
            <button onClick={() => change({ [key]: '' })}>使用默认{key === 'logo' ? '图标' : '插图'}</button>
          </div>)}
        </>}
        {tab === 2 && <>
          <label>模块顺序<select value={Number(site.reverse)} onChange={e => change({reverse:e.target.value === '1'})}><option value="0">主视觉在前</option><option value="1">快捷入口在前</option></select></label>
          {(['nav','links'] as const).map(key => <div key={key}><h3>{key === 'nav' ? '顶部导航' : '快捷入口'}</h3>
            {site[key].map((item,i) => <div className="sortLine" key={item}>{labels[item]}
              <button aria-label={'上移'+labels[item]} disabled={!i} onClick={() => order(key,i,-1)}>↑</button>
              <button aria-label={'下移'+labels[item]} disabled={i===site[key].length-1} onClick={() => order(key,i,1)}>↓</button>
            </div>)}</div>)}
          <label>推荐菌种 · 最多 4 个
            <input placeholder="中文名或拉丁名" value={keyword}
              onChange={e => { setKeyword(e.target.value); setMatches([]); }}
              onKeyDown={e => { if (e.key === 'Enter' && !e.nativeEvent.isComposing) void search(); }} />
          </label>
          <button onClick={() => void search()}>查找已发布菌种</button>
          {matches.map(item => <button key={item.slug} className="version"
            disabled={!item.slug || site.featured.length >= 4 || site.featured.includes(item.slug)}
            onClick={() => change({featured:[...site.featured,item.slug]})}>
            ＋ {item.chineseName || item.latinName}<small>{item.latinName}</small>
          </button>)}
          {site.featured.map(id => <div className="sortLine" key={id}>{id}<button onClick={() => change({featured:site.featured.filter(v => v!==id)})}>移除</button></div>)}
        </>}
        {tab === 3 && <>
          <p>选择版本载入预览，发布后才会替换线上内容。</p>
          <button onClick={backup}>导出配置</button>
          <button onClick={() => upload.current?.click()}>导入为草稿</button>
          <input hidden ref={upload} type="file" accept=".json" onChange={async e => {
            const file = e.target.files?.[0];
            e.target.value = '';
            if (!file || file.size > 1000000) return setMessage('请选择小于 1 MB 的配置');
            try { await save(false,JSON.parse(await file.text())); } catch { setMessage('配置文件无法解析'); }
          }}/>
          <button onClick={() => { if (!dirty || window.confirm("放弃未保存修改并载入默认首页？")) change(defaults); }}>载入默认首页</button>
          {state.history.map(v => <button className="version" key={v.id} onClick={() => void run(async () => {
            if (dirty && !window.confirm("放弃未保存修改并载入历史版本？")) return;
            setSite(await request<Site>(path+'/'+v.id));setMessage('已载入 V'+v.id+'，尚未发布');
          })}>V{v.id} · {v.published?'发布':'草稿'} · {v.author}<small>{new Date(v.createdAt).toLocaleString()}</small></button>)}
          {state.nextBefore && <button onClick={() => void run(loadMore)}>加载更多历史版本</button>}
        </>}
      </fieldset>
      <section className="previewBox">
        <strong>首页实时预览</strong>
        <div className="preview" onClickCapture={e => {
          e.preventDefault();e.stopPropagation();
          const el = e.target as Element;
          const field = el.closest('h1 span')?'accent':el.closest('h1')?'title':el.closest('p')?'description':el.closest('a')?'button':el.closest('b')?'brand':'';
          setTab(field ? 0 : el.closest('.labArt,img') ? 1 : 2);
          if (field) requestAnimationFrame(() => document.getElementById(field)?.focus());
        }}>
          <div className="miniHeader"><img width="24" height="24" src={site.logo || '/fungi-mark.svg'} alt=""/><b style={{color:site.color}}>{site.brand}</b>{site.nav.map(n => <span key={n}>{labels[n]}</span>)}</div>
          <Landing site={site} navigate={() => {}}/>
          {site.featured.length>0 && <p>推荐菌种　{site.featured.join(' · ')}</p>}
        </div>
        <small>点击预览中的文字或插图即可定位编辑项</small>
      </section>
    </div>}
  </section>;
}
