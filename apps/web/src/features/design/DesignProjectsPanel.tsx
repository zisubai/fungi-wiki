import { FormEvent, useEffect, useState } from 'react';
import { incomingReading, parseNotes, saveNotes, type Reading } from './reading';
import { request } from '../../api';
import type { DesignProject, Pathway, ProjectPathway, Species, User } from '../../types';

const emptyForm = { name: '', targetType: 'product' as const, targetValue: '', objective: '', chassisSpeciesId: '', notes: '' };

export function DesignProjectsPanel({ user }: { user: User | null }) {
  const [incoming] = useState(incomingReading);
  const [readings, setReadings] = useState<Reading[]>(incoming ? [incoming] : []);
  const [busy, setBusy] = useState(false);
  const [projects, setProjects] = useState<DesignProject[]>([]);
  const [chassis, setChassis] = useState<Species[]>([]);
  const [form, setForm] = useState<{name:string;targetType:'function'|'product';targetValue:string;objective:string;chassisSpeciesId:string;notes:string}>(incoming ? {
    ...emptyForm, name: incoming.title.slice(0, 80) + ' · 阅读笔记', targetType: 'function', targetValue: '文献梳理'
  } : emptyForm);
  const [editingID, setEditingID] = useState('');
  const [error, setError] = useState('');
  const [notice, setNotice] = useState('');
  const [pathways, setPathways] = useState<Pathway[]>([]);
  const [projectPathways, setProjectPathways] = useState<ProjectPathway[]>([]);
  const [activeProject, setActiveProject] = useState<DesignProject | null>(null);
  const [pathwayQuery, setPathwayQuery] = useState('');
  const [pathwayBusy, setPathwayBusy] = useState('');

  async function load() {
    if (!user) return;
    try {
      const [projectData, speciesData, pathwayData] = await Promise.all([
        request<{items:DesignProject[]}>('/api/me/design-projects'),
        request<{items:Species[]}>('/api/search?limit=100&offset=0&sort=quality'),
        request<{items:Pathway[]}>('/api/pathways'),
      ]);
      setProjects(projectData.items);
      setChassis(speciesData.items.filter((item) => item.isModelOrganism && item.status === 'published'));
      setPathways(pathwayData.items);
    } catch (cause) { setError(cause instanceof Error ? cause.message : '设计项目加载失败'); }
  }

  useEffect(() => { void load(); }, [user?.id]);
  if (!user) return (
    <section className="panel designLogin">
      <div className="projectExample">
        <small>项目示例 · 仅供预览</small>
        <h2>糖酵解文献阅读笔记</h2>
        <dl>
          <div><dt>想弄清的问题</dt><dd>两篇论文对同一条通路的描述有什么不同？</dd></div>
          <div><dt>相关通路</dt><dd>糖酵解途径</dd></div>
          <div><dt>我的备注</dt><dd>已读完第一篇，下一步核对第二篇引用的原始文献。</dd></div>
        </dl>
        <a href="/pathways?q=糖酵解">查看示例中的糖酵解途径 →</a>
      </div>
      <div>
        <h2>{incoming ? '登录后加入项目' : '登录后创建设计项目'}</h2>
        {incoming && <strong className="readingTitle">{incoming.title}</strong>}
        <p>只查资料时，直接用菌种检索就够了。需要分几次阅读、记录问题和整理笔记时，再建一个项目。</p>
        <a className="projectLoginLink" href={'/account?from=designs' + (incoming ? '&' + window.location.search.slice(1) : '')}>登录 / 注册</a>
      </div>
    </section>
  );

  function edit(project: DesignProject) {
    const saved = parseNotes(project.notes);
    setReadings(incoming && window.location.search && !saved.readings.some(item => item.href === incoming.href)
      ? [...saved.readings, incoming] : saved.readings);
    setEditingID(project.id);
    document.querySelector('.designForm')?.scrollIntoView?.({block:'start'});
    setForm({ name: project.name, targetType: project.targetType, targetValue: project.targetValue, objective: project.objective, chassisSpeciesId: project.chassisSpeciesId ?? '', notes: saved.notes });
  }
  function reset() { setEditingID(''); setForm(emptyForm); setReadings([]); window.history.replaceState({}, '', '/designs'); }
  async function submit(event: FormEvent) {
    event.preventDefault();
    if (busy) return;
    setBusy(true); setError(''); setNotice('');
    try {
      await request(editingID ? `/api/me/design-projects/${editingID}` : '/api/me/design-projects', { method: editingID ? 'PUT' : 'POST', body: JSON.stringify({...form, notes: saveNotes(form.notes, readings)}) });
      setNotice(editingID ? '设计项目已更新。' : '设计项目已创建。'); reset(); await load();
    } catch (cause) { setError(cause instanceof Error ? cause.message : '设计项目保存失败'); } finally { setBusy(false); }
  }
  async function remove(id: string) {
    if (!window.confirm('删除项目及其中的笔记和阅读清单？')) return;
    try { await request(`/api/me/design-projects/${id}`, { method: 'DELETE' }); if (editingID === id) reset(); await load(); }
    catch (cause) { setError(cause instanceof Error ? cause.message : '设计项目删除失败'); }
  }
  async function managePathways(project: DesignProject) { setActiveProject(project);setPathwayQuery('');setError('');try { const data=await request<{items:ProjectPathway[]}>(`/api/me/design-projects/${project.id}/pathways`); setProjectPathways(data.items); } catch(cause){setError(cause instanceof Error?cause.message:'项目通路加载失败')} }
  async function savePathway(pathwayID:string,role:ProjectPathway['role']){if(!activeProject)return;setPathwayBusy(pathwayID);setError('');try{await request(`/api/me/design-projects/${activeProject.id}/pathways`,{method:'PUT',body:JSON.stringify({pathwayId:pathwayID,role,notes:''})});const data=await request<{items:ProjectPathway[]}>(`/api/me/design-projects/${activeProject.id}/pathways`);setProjectPathways(data.items);setNotice(role==='candidate'?'候选通路已添加。':'通路角色已更新。')}catch(cause){setError(cause instanceof Error?cause.message:'通路关联失败')}finally{setPathwayBusy('')}}
  async function unlinkPathway(pathwayID:string){if(!activeProject)return;setPathwayBusy(pathwayID);setError('');try{await request(`/api/me/design-projects/${activeProject.id}/pathways/${pathwayID}`,{method:'DELETE'});setProjectPathways(items=>items.filter(item=>item.id!==pathwayID));setNotice('通路已从项目移除。')}catch(cause){setError(cause instanceof Error?cause.message:'通路移除失败')}finally{setPathwayBusy('')}}

  return <section className="designWorkspace">
    {incoming && window.location.search && <div className="readingImport">
      <strong>待加入 · {incoming.title}</strong>
      <label>保存到
        <select disabled={busy} value={editingID} onChange={event => {
          const project = projects.find(item => item.id === event.target.value);
          if (!project) {
            setEditingID('');
            setForm({...emptyForm, name: incoming.title.slice(0,80) + ' · 阅读笔记', targetType:'function', targetValue:'文献梳理'});
            setReadings([incoming]);
            return;
          }
          edit(project);
        }}>
          <option value="">新建项目</option>
          {projects.map(project => <option key={project.id} value={project.id}>{project.name}</option>)}
        </select>
      </label>
    </div>}
    {(error || notice) && <div className={`message ${error ? 'error' : 'success'}`}>{error || notice}</div>}
    <div className="designGrid"><div className="panel"><div className="panelTitle"><div><h2>我的项目</h2><p>{projects.length} 个设计草稿</p></div></div>
      <div className="designList">{projects.map((project) => <article key={project.id}><div><strong>{project.name}</strong><span>{project.targetType === 'product' ? '目标产物' : '目标功能'}：{project.targetValue}</span><ReadingProgress notes={project.notes} /><small>底盘：{project.chassisLatinName || '待选择'} · 风险：{project.riskLevel}</small></div><div><button onClick={() => void managePathways(project)}>通路</button><button onClick={() => edit(project)}>编辑</button><button className="danger" onClick={() => void remove(project.id)}>删除</button></div></article>)}{!projects.length && <p className="empty">还没有项目。用“新建设计项目”表单保存第一份草稿。</p>}</div>
    </div><form className="panel designForm" onSubmit={submit}><div className="panelTitle"><div><h2>{editingID ? '编辑项目' : '新建设计项目'}</h2><p>保存后可在“我的项目”继续阅读。</p></div>{editingID && <button type="button" onClick={reset}>取消</button>}</div>
      <label><span>项目名称 *</span><input required maxLength={200} placeholder="例如：糖酵解文献阅读笔记" value={form.name} onChange={(event) => setForm({...form,name:event.target.value})} /></label>
      <label><span>目标类型 *</span><select value={form.targetType} onChange={(event) => setForm({...form,targetType:event.target.value as 'function'|'product'})}><option value="product">目标产物</option><option value="function">目标功能</option></select></label>
      <label><span>目标内容 *</span><input required maxLength={255} placeholder={form.targetType === 'function' ? '例如：糖代谢' : '例如：乳酸'} value={form.targetValue} onChange={(event) => setForm({...form,targetValue:event.target.value})} /></label>
      <label><span>研究目标</span><textarea rows={3} placeholder="这次阅读想弄清什么问题？" value={form.objective} onChange={(event) => setForm({...form,objective:event.target.value})} /></label>
      <label><span>候选底盘菌</span><select value={form.chassisSpeciesId} onChange={(event) => setForm({...form,chassisSpeciesId:event.target.value})}><option value="">暂不选择</option>{chassis.map((item) => <option value={item.id} key={item.id}>{item.latinName} {item.chineseName && `· ${item.chineseName}`}</option>)}</select></label>
      {readings.length > 0 && <section className="readingList">
        <strong>阅读清单 · 已读 {readings.filter(item => item.done).length}/{readings.length}</strong>
        {readings.map(item => <div key={item.href}>
          <input type="checkbox" aria-label={'已读 ' + item.title} checked={item.done} onChange={() =>
            setReadings(items => items.map(row => row === item ? {...row, done: !row.done} : row))} />
          <a href={item.href} target="_blank" rel="noreferrer">{item.title} ↗</a>
          <button type="button" onClick={() => setReadings(items => items.filter(row => row !== item))}>移除</button>
        </div>)}
      </section>}
      <label><span>备注</span><textarea rows={3} placeholder="记下文献出处、疑问或下次要看的内容" value={form.notes} onChange={(event) => setForm({...form,notes:event.target.value})} /></label>
      <button className="primary" disabled={busy || !form.name.trim() || !form.targetValue.trim()}>{editingID ? '保存修改' : '创建草稿'}</button>
    </form></div>{activeProject&&<div className="panel projectPathways"><div className="panelTitle"><div><h2>{activeProject.name} · 项目通路</h2><p>已关联 {projectPathways.length} 条；候选关系不代表方案已经过实验验证。</p></div><button onClick={()=>setActiveProject(null)}>关闭</button></div><div className="linkedPathways">{projectPathways.map(item=><article key={item.id}><div><strong>{item.name}</strong><small>{item.inputCompounds.join('、')||'输入待补充'} → {item.outputCompounds.join('、')||'输出待补充'}</small></div><div><select aria-label={`${item.name}的项目角色`} value={item.role} disabled={pathwayBusy===item.id} onChange={event=>void savePathway(item.id,event.target.value as ProjectPathway['role'])}><option value="candidate">候选通路</option><option value="primary">主要通路</option><option value="supporting">辅助通路</option></select><button className="danger" disabled={pathwayBusy===item.id} onClick={()=>void unlinkPathway(item.id)}>{pathwayBusy===item.id?'处理中…':'移除'}</button></div></article>)}{!projectPathways.length&&<p className="empty">尚未关联通路，请从下方通路库添加候选。</p>}</div><div className="pathwayCandidates"><div className="candidateHeader"><strong>添加公开通路</strong><input aria-label="筛选候选通路" placeholder="按名称、分类或产物筛选" value={pathwayQuery} onChange={event=>setPathwayQuery(event.target.value)}/></div>{pathways.filter(item=>!projectPathways.some(link=>link.id===item.id)).filter(item=>!pathwayQuery||`${item.name} ${item.category} ${item.inputCompounds.join(' ')} ${item.outputCompounds.join(' ')}`.toLowerCase().includes(pathwayQuery.toLowerCase())).map(item=><button disabled={Boolean(pathwayBusy)} key={item.id} onClick={()=>void savePathway(item.id,'candidate')}><span>{pathwayBusy===item.id?'添加中…':`＋ ${item.name}`}</span><small>{item.category} · {item.inputCompounds.join('、')||'待补充'} → {item.outputCompounds.join('、')||'待补充'}</small></button>)}</div></div>}
  </section>;
}

function ReadingProgress({notes}: {notes: string}) {
  const {readings} = parseNotes(notes);
  if (!readings.length) return null;
  const next = readings.find(item => !item.done);
  return <span>已读 {readings.filter(item => item.done).length}/{readings.length}
    {next && <a href={next.href}> 继续阅读 →</a>}
  </span>;
}
