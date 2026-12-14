import { useEffect, useState } from 'react';
import { request } from '../../api';
import type { DesignProject } from '../../types';

const labels = { species: '菌种', pathway: '通路', evidence: '文献' };
type Kind = keyof typeof labels;
type Reference = { kind: Kind; targetId: string };
type Item = Reference & { id: string; title: string; locator: string; note: string; projectId: string };

export function pendingReference() {
  const query = new URLSearchParams(location.search);
  const kind = query.get('kind');
  const targetId = query.get('ref');
  if ((kind === 'species' || kind === 'evidence' || kind === 'pathway') && targetId && /^[a-f0-9-]{36}$/i.test(targetId)) {
    return { kind, targetId } as Reference;
  }
}

export function referenceQuery(ref?: Reference) {
  return ref ? new URLSearchParams({ kind: ref.kind, ref: ref.targetId }).toString() : '';
}

export function SaveLink({ kind, targetId }: Reference) {
  return <a className="saveLink" href={'/designs?' + referenceQuery({ kind, targetId })}>保存{labels[kind]}到项目</a>;
}

function sourceLink(item: Item) {
  if (item.kind === 'pathway') return '/pathways?q=' + encodeURIComponent(item.locator) + '#pathway-' + item.targetId;
  return '/species/' + encodeURIComponent(item.locator) + (item.kind === 'evidence' ? '#evidence-' + item.targetId : '');
}

function ReadingNote({ item, editable, onChange, hidden }: {
  hidden: boolean;
  item: Item; editable: boolean; onChange: (next?: Item) => void;
}) {
  const [text, setText] = useState(item.note);
  useEffect(() => {
    if (text === item.note) return;
    function warn(event: BeforeUnloadEvent) { event.preventDefault(); event.returnValue = true; }
    window.addEventListener('beforeunload', warn);
    return () => window.removeEventListener('beforeunload', warn);
  }, [text, item.note]);
  const [status, setStatus] = useState('');
  const [busy, setBusy] = useState(false);
  async function update(remove = false) {
    if (remove && !window.confirm('从项目中移除这条资料和对应笔记？')) return;
    setBusy(true);
    setStatus('');
    try {
      await request('/api/me/reading/' + item.id, remove ? { method: 'DELETE' } :
        { method: 'PATCH', body: JSON.stringify({ note: text }) });
      onChange(remove ? undefined : { ...item, note: text });
      setStatus('已保存');
    } catch { setStatus('操作失败，请重试。'); }
    finally { setBusy(false); }
  }
  return <li hidden={hidden}>
    <small>{labels[item.kind]}</small> <a href={sourceLink(item)} target="_blank" rel="noreferrer">{item.title} ↗</a>
    {editable ? <>
      <textarea aria-label={item.title + '的笔记'} value={text} placeholder="记录页码、疑问或阅读进度" rows={2}
        maxLength={4000} disabled={busy} onChange={e => { setText(e.target.value); setStatus('尚未保存'); }} />
      <div className="readingActions">
        <button disabled={busy || text === item.note} onClick={() => update()}>保存笔记</button>
        <button disabled={busy} onClick={() => update(true)}>移除资料</button>
        <small role="status">{status}</small>
      </div>
    </> : <p>{item.note}</p>}
  </li>;
}

export function ReadingList({ projects, selected, onSelect }: {
  projects: DesignProject[]; selected: string; onSelect: (id: string) => void;
}) {
  const [pending, setPending] = useState(pendingReference);
  const [title, setTitle] = useState('');
  const [filter, setFilter] = useState('');
  const [items, setItems] = useState<Item[]>([]);
  const [busy, setBusy] = useState(true);
  const [message, setMessage] = useState('');
  const drafts = pending ? projects.filter(p => p.status === 'draft') : projects;
  const project = drafts.find(p => p.id === selected) ?? drafts[0];
  const list = items.filter(item => item.projectId === project?.id);
  const filtered = list.filter(item => [labels[item.kind], item.title, item.note].join(' ').toLowerCase().includes(filter.trim().toLowerCase()));
  const saved = pending && list.some(item => item.kind === pending.kind && item.targetId === pending.targetId);

  async function refresh() {
    const data = await request<{ items: Item[] }>('/api/me/reading');
    setItems(data.items ?? []);
  }
  useEffect(() => {
    refresh().catch(() => setMessage('资料暂时无法加载，请刷新重试。')).finally(() => setBusy(false));
    if (pending) request<{title: string}>('/api/me/reading/source/' + pending.kind + '/' + pending.targetId)
      .then(data => setTitle(data.title)).catch(() => setMessage('无法读取这份资料，请确认来源仍然公开。'));
  }, []);

  function clearPending() {
    window.history.replaceState({}, '', '/designs');
    setPending(undefined);
    setFilter('');
  }
  async function save() {
    if (!pending || !project || busy) return;
    setBusy(true);
    try {
      await request('/api/me/reading/' + project.id, { method: 'POST', body: JSON.stringify(pending) });
      onSelect(project.id);
      clearPending();
      setMessage('已保存到「' + project.name + '」。');
      await refresh();
    } catch (err) { setMessage(err instanceof Error ? err.message : '请刷新后核对资料。'); }
    finally { setBusy(false); }
  }
  if (!pending && !projects.length && !message) return null;
  return <section className="panel readingList" id="reading-list">
    <h2>项目资料夹</h2>
    {pending && <p>待保存的{labels[pending.kind]} · <strong>{title || '正在核对来源'}</strong></p>}
    <div className="readingActions">
      {project ? <select aria-label="选择项目资料夹" value={project.id} onChange={e => { onSelect(e.target.value); setFilter(''); setMessage(''); }}>
        {drafts.map(p => <option key={p.id} value={p.id}>项目 · {p.name}</option>)}
      </select> : <span>请先新建草稿，创建后可在这里确认保存。</span>}
      {pending && <>
        {project && <button disabled={!title || busy || saved} onClick={save}>{saved ? '已在此项目中' : '确认保存'}</button>}
        <a href="#project-form">新建项目</a>
        <button onClick={clearPending} disabled={busy}>取消</button>
      </>}
    </div>
    {message && <p role="status">{message}</p>}
    {project && <p>这里收集的是个人阅读资料。放在一起不代表文献已证实它们有关联。</p>}
    {project && !busy && !list.length && <p>还没有资料。去<a href="/#catalog">检索菌种</a>或<a href="/pathways">查看通路</a>，打开详情后选择保存。</p>}
    {list.length > 0 && <div className="readingActions">
      <input type="search" className="paperSearch" aria-label="查找项目资料" placeholder="搜索资料名、类型或笔记" value={filter} onChange={e => setFilter(e.target.value)} />
      <small>显示 {filtered.length} / {list.length} 条</small>
      <button onClick={() => {
        const lines = list.map(item => [labels[item.kind] + ' · ' + item.title, location.origin + sourceLink(item), item.note].join('\n'));
        const url = URL.createObjectURL(new Blob([[project.name, ...lines].join('\n\n')], { type: 'text/plain;charset=utf-8' }));
        const link = document.createElement('a');
        link.href = url;
        link.download = '项目阅读笔记.txt';
        link.click();
        setTimeout(() => URL.revokeObjectURL(url), 1000);
      }}>导出全部已保存笔记</button>
      <a href="#project-form">管理项目</a>
    </div>}
    <ul>{items.map(item => <ReadingNote hidden={!filtered.includes(item)} key={item.id} item={item} editable={project?.status === 'draft'}
      onChange={next => setItems(all => next ? all.map(x => x.id === item.id ? next : x) : all.filter(x => x.id !== item.id))} />)}</ul>
  </section>;
}
