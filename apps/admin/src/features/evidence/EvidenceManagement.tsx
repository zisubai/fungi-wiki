import { AbstractAssistant } from './AbstractAssistant';
import { ImportPapers, type Paper } from './ImportPapers';
import { useMetadata, type Metadata } from './useMetadata';
import { FormEvent, useEffect, useState } from 'react';
import { Completeness, extractDOI } from './Citation';
import { request } from '../../api';
import { Messages, PageHeader, Pagination, usePagination } from '../../components/Common';
import type { Evidence, ListResponse, Species } from '../../types';

const emptyForm = { abstract: '', title: '', authors: '', journal: '', publicationYear: '', doi: '', pmid: '', sourceUrl: '', conclusion: '', evidenceLevel: 'medium', evidenceScore: 50 };

type Submission = { id: string; status: 'pending' | 'approved' | 'rejected'; comment: string; input: Evidence };
const states = { pending: '待审核', approved: '已通过', rejected: '已驳回' };

export function EvidenceManagement() {
  const [history, setHistory] = useState<Submission[]>([]);
  const [queue, setQueue] = useState('');
  const [page, setPage] = useState(1);
  const [total, setTotal] = useState(0);
  const [revision, refresh] = useState(0);
  const [pending, setPending] = useState(false);
  const [species, setSpecies] = useState<Species[]>([]);
  const [selected, setSelected] = useState('');
  const [items, setItems] = useState<Evidence[]>([]);
  const [error, setError] = useState('');
  const [notice, setNotice] = useState('');
  const [imported, setImported] = useState<Paper>();
  const [draft, setForm] = useState(emptyForm);
  const [edited, setEdited] = useState<Partial<Record<keyof Metadata, boolean>>>({});
  const [revisionID, resetAssistant] = useState(0);
  function resetDraft() {
    resetAssistant(n => n + 1);
    setImported(undefined);
    setForm(emptyForm);
    setEdited({});
  }
  const pages = usePagination(items, 10);

  useEffect(() => {
    let active = true;
    const path = queue
      ? `/api/search?papers=${queue}&sort=name&limit=50&offset=${(page - 1) * 50}`
      : '/api/admin/species?limit=100';
    setSpecies([]);
    setSelected('');
    setTotal(0);
    setError('');
    void request<ListResponse<Species> & { total?: number }>(path)
      .then(x => {
        if (!active) return;
        if (!x.items.length && page > 1) { setPage(page - 1); return; }
        setSpecies(x.items);
        setTotal(x.total ?? x.items.length);
        setSelected(x.items[0]?.slug ?? '');
      })
      .catch(e => { if (active) setError(e instanceof Error ? e.message : '菌种加载失败'); });
    return () => { active = false; };
  }, [queue, page, revision]);

  const [detailRevision, reloadDetails] = useState(0);
  useEffect(() => {
    let active = true;
    setItems([]);
    setHistory([]);
    if (!selected) return;
    void request<ListResponse<Submission>>(`/api/admin/species/${selected}/evidence-submissions`)
      .then(x => { if (active) setHistory(x.items); })
      .catch(() => { if (active) setError('提交记录加载失败，请刷新重试'); });
    void request<ListResponse<Evidence>>(`/api/admin/species/${selected}/evidences`)
      .then(x => { if (active) setItems(x.items); })
      .catch(e => { if (active) setError(e instanceof Error ? e.message : '加载失败'); });
    return () => { active = false; };
  }, [selected, detailRevision]);

  function resetSelection() {
    if (draft !== emptyForm && !window.confirm('切换条目会清空尚未保存的文献，确认继续？')) return false;
    resetDraft();
    setNotice('');
    setError('');
    pages.resetPage();
    return true;
  }

  function reload() {
    if (queue) refresh(n => n + 1);
    else reloadDetails(n => n + 1);
  }

  const detected = extractDOI(draft.sourceUrl);
  const doi = extractDOI(draft.doi) || (!draft.doi.trim() ? detected : '');
  const doiError = draft.doi.trim() && !doi ? '请核对 DOI 格式' : detected && doi !== detected ? 'DOI 与来源链接不一致' : '';
  const changedPaper = !!imported?.doi && doi !== imported.doi;
  const seed = imported?.doi === doi && imported.title ? imported : undefined;
  const { result, retry } = useMetadata(doiError || !selected || seed ? '' : doi);
  const form = { ...draft };
  if (changedPaper && draft.abstract === imported?.excerpt) form.abstract = '';
  const filled: string[] = [];
  const labels = { title: '标题', authors: '作者', journal: '期刊', publicationYear: '年份' };
  for (const key of Object.keys(labels) as (keyof Metadata)[]) {
    const value = seed ? String(seed[key] ?? '') : result?.data?.[key];
    if (value && !draft[key] && !edited[key]) {
      form[key] = value;
      filled.push(labels[key]);
    }
  }
  function editField(key: keyof Metadata, value: string) {
    setEdited(prev => ({ ...prev, [key]: true }));
    setForm(prev => ({ ...prev, [key]: value }));
  }
  const existing = items.find(x => doi && extractDOI(x.doi || '') === doi || form.pmid.trim() && x.pmid === form.pmid.trim());

  async function submit(event: FormEvent) {
    event.preventDefault();
    if (!selected || pending || doiError) return;
    setPending(true);
    setError('');
    try {
      await request(`/api/admin/species/${selected}/evidences`, { method: 'POST', body: JSON.stringify({ ...form, doi, publicationYear: form.publicationYear ? Number(form.publicationYear) : null }) });
      setNotice('文献已提交审核，通过后才会加入证据列表。'); resetDraft(); reloadDetails(n => n + 1);
    } catch (e) { setError(e instanceof Error ? e.message : '保存失败'); } finally { setPending(false); }
  }
  async function remove(id: string) {
    if (!window.confirm('确认删除该证据关联？')) return;
    if (queue && !resetSelection()) return;
    setPending(true);
    try { await request(`/api/admin/species/${selected}/evidences/${id}`, { method: 'DELETE' }); reload(); }
    catch (e) { setError(e instanceof Error ? e.message : '删除失败'); } finally { setPending(false); }
  }

  return <section className="content">
    <PageHeader title="文献证据" description="维护文献来源、实验结论和证据等级。" />
    <ImportPapers disabled={pending || !selected} onPick={paper => {
      if (!resetSelection()) return;
      setImported(paper);
      const excerpt = paper.excerpt || '';
      setForm({ ...emptyForm, doi: paper.doi, abstract: /[一-龥]{3}/.test(excerpt) ? excerpt : '' });
    }} />
    <fieldset className="sourceQueue" disabled={pending}>
      <label>文献待办
        <select value={queue} onChange={e => { if (!resetSelection()) return; setPage(1); setQueue(e.target.value); }}>
          <option value="">常用列表（前 100 条）</option>
          <option value="taxonomy">仅有分类资料</option>
          <option value="without">所有暂无文献的已发布条目</option>
        </select>
      </label>
      <select aria-label="关联菌种" value={selected} onChange={e => { if (!resetSelection()) return; setSelected(e.target.value); }}>
        {species.map(x => <option key={x.id} value={x.slug}>{x.latinName}</option>)}
      </select>
      <button onClick={() => { if (!queue || resetSelection()) reload(); }}>刷新</button>
      {queue && <span>待补文献 {total} 条</span>}
      {queue && <Pagination page={page} pageCount={Math.ceil(total / 50)} total={total}
        onPage={next => { if (!resetSelection()) return; setPage(next); }} />}
    </fieldset>
    <Messages error={error} notice={notice} />
    {history.length > 0 && <details className="citationHistory" key={selected}>
      <summary>最近提交（{history.length}） · 待审核 {history.filter(x => x.status === 'pending').length}</summary>
      {history.map(x => <article key={x.id}>
        <strong>{states[x.status]} · {x.input.title}</strong>
        {x.status === 'rejected' && <button disabled={pending} onClick={() => {
          if (resetSelection()) setForm({ ...emptyForm, ...x.input, publicationYear: String(x.input.publicationYear ?? '') });
        }}>修改后重新提交</button>}
        <p>{x.input.conclusion}</p>
        {x.comment && <p>审核意见 · {x.comment}</p>}
      </article>)}
    </details>}
    <section className="mainGrid"><div className="panel tablePanel"><div className="panelTitle"><h3>证据列表</h3><span>{items.length} 条</span></div><div className="evidenceList">{pages.pageItems.map((x) => <article key={x.id}><strong>{x.isTaxonomy && <small>分类资料 · </small>}{x.title}</strong><Completeness item={x} />{x.abstract && <details><summary>摘要</summary>{x.abstract}</details>}<p>{x.conclusion}</p><small>{x.journal} {x.publicationYear ?? ''} · {x.evidenceLevel} · {x.evidenceScore} 分</small><button disabled={pending} className="danger" onClick={() => remove(x.id)}>删除</button></article>)}{!items.length && <div className="empty">暂无文献证据。</div>}</div><Pagination {...pages} /></div>
      {selected && <form className="panel formPanel" onSubmit={submit}><div className="panelTitle"><h3>新增文献证据</h3><small>{species.find(x => x.slug === selected)?.latinName}</small></div>
        <div className="twoCols"><label><span>DOI</span><input value={form.doi} placeholder="编号或 DOI 链接" onBlur={() => { if (doi && draft.doi.trim()) setForm({ ...draft, doi }); }} onChange={(e) => setForm({ ...draft, doi: e.target.value })} /></label><label><span>PMID</span><input value={form.pmid} onChange={(e) => setForm({ ...draft, pmid: e.target.value })} /></label></div>
        <label><span>来源链接</span><input type="url" value={form.sourceUrl} onChange={(e) => setForm({ ...draft, sourceUrl: e.target.value })} /></label>
        {doiError ? <small role="alert">{doiError}</small> : doi && <small>识别到 DOI · {doi}</small>}
        {existing && <small>已有文献《{existing.title}》，可补充不同结论。</small>}
        {doi && !doiError && <div className="lookupStatus" role="status">
          {result?.error ? <>{result.error} <button type="button" onClick={retry}>重试</button></>
            : !result && !seed ? '正在查询 Crossref…'
            : filled.length ? 'Crossref 已补全' + filled.join('、') + '，请核对后提交。'
            : 'Crossref 未补充新字段，已保留手填内容。'}
        </div>}
        <Completeness item={form} />
        <label><span>文献标题 *</span><input required value={form.title} onChange={(e) => editField('title', e.target.value)} /></label>
        <label><span>作者</span><input value={form.authors} onChange={(e) => editField('authors', e.target.value)} /></label>
        <div className="twoCols"><label><span>期刊</span><input value={form.journal} onChange={(e) => editField('journal', e.target.value)} /></label><label><span>年份</span><input type="number" value={form.publicationYear} onChange={(e) => editField('publicationYear', e.target.value)} /></label></div>
        {!changedPaper && imported?.excerpt && <details><summary>PDF 摘要原文 · 仅供核对</summary><p>{imported.excerpt}</p></details>}
        <AbstractAssistant key={JSON.stringify([selected, revisionID, doi])}
          excerpt={changedPaper ? '' : imported?.excerpt || ''} current={form.abstract} disabled={pending}
          onApply={abstract => setForm(prev => ({ ...prev, abstract }))} />
        <label><span>中文摘要</span><textarea rows={5} maxLength={4000} value={form.abstract} placeholder="请核对摘录，或填写中文概述" onChange={e => setForm({ ...draft, abstract: e.target.value })} /></label>
        <button type="button" disabled={!form.abstract} onClick={() => setForm({ ...draft, abstract: form.abstract.trim().replace(/\s+/g, ' ').replace(/([一-龥]) +(?=[一-龥])/g, '$1') })}>整理摘要空格和换行</button>
        <label><span>实验结论 *</span><textarea required rows={4} value={form.conclusion} onChange={(e) => setForm({ ...draft, conclusion: e.target.value })} /></label>
        <div className="twoCols"><label><span>证据等级</span><select value={form.evidenceLevel} onChange={(e) => setForm({ ...draft, evidenceLevel: e.target.value })}><option value="low">低</option><option value="medium">中</option><option value="high">高</option><option value="expert_verified">专家确认</option></select></label><label><span>证据分</span><input type="number" min="0" max="100" value={form.evidenceScore} onChange={(e) => setForm({ ...draft, evidenceScore: Number(e.target.value) })} /></label></div>
        <button className="primary full" disabled={!selected || pending || !!doiError}>提交审核</button></form>}</section>
  </section>;
}
