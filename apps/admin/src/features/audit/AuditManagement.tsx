import { useEffect, useMemo, useState } from 'react';
import { request } from '../../api';
import { Messages, PageHeader, Pagination, usePagination } from '../../components/Common';
import type { AuditRecord, ListResponse } from '../../types';

type Decision = { id:string; action:'approve'|'reject' } | null;

function DetailSummary({ item }:{ item:AuditRecord }) {
  const detail=item.details??{};
  if (item.entityType === 'evidence') {
    const link = String(detail.sourceUrl || '');
    const doi = String(detail.doi || '');
    return <dl className="auditDetails">
      <div><dt>标题</dt><dd>{String(detail.title)}</dd></div>
      <div><dt>书目信息</dt><dd>{[detail.authors, detail.journal, detail.publicationYear].filter(Boolean).join(' · ') || '未填写'}</dd></div>
      <div><dt>文献标识</dt><dd>{doi && <a href={'https://doi.org/' + doi} target="_blank" rel="noreferrer">{doi}</a>}
        {detail.pmid ? ' PMID ' + String(detail.pmid) : ''}
        {!doi && !detail.pmid && '未填写'}</dd></div>
      <div><dt>来源</dt><dd>{/^https?:\/\//i.test(link) ? <a href={link} target="_blank" rel="noreferrer">{link}</a> : '未填写'}</dd></div>
      {detail.abstract ? <div><dt>摘要</dt><dd>{String(detail.abstract)}</dd></div> : null}
      <div><dt>结论</dt><dd>{String(detail.conclusion)}</dd></div>
      <div><dt>等级与评分</dt><dd>{String(detail.evidenceLevel)} · {Number(detail.evidenceScore)} 分</dd></div>
    </dl>;
  }
  if(item.entityType==='pathway') return <dl className="auditDetails"><div><dt>分类</dt><dd>{String(detail.category||'未分类')}</dd></div><div><dt>输入 → 输出</dt><dd>{(detail.inputs as string[]|undefined)?.join('、')||'-'} → {(detail.outputs as string[]|undefined)?.join('、')||'-'}</dd></div><div><dt>证据摘要</dt><dd>{String(detail.evidenceSummary||'未填写')}</dd></div><div><dt>数据来源</dt><dd>{String(detail.source||'未填写')}</dd></div></dl>;
  return <dl className="auditDetails"><div><dt>安全等级</dt><dd>{String(detail.safetyLevel||'未填写')}</dd></div><div><dt>质量评分</dt><dd>{String(detail.qualityScore??0)} 分</dd></div><div><dt>摘要</dt><dd>{String(detail.summary||'未填写')}</dd></div></dl>;
}

export function AuditManagement() {
  const[items,setItems]=useState<AuditRecord[]>([]);const[error,setError]=useState('');const[notice,setNotice]=useState('');const[type,setType]=useState<'all'|AuditRecord['entityType']>('all');const[decision,setDecision]=useState<Decision>(null);const[comment,setComment]=useState('');const[busy,setBusy]=useState(false);
  const filtered=useMemo(()=>type==='all'?items:items.filter(item=>item.entityType===type),[items,type]);
  const pages=usePagination(filtered,10);
  async function load(){try{const data=await request<ListResponse<AuditRecord>>('/api/admin/audits?status=pending');setItems(data.items)}catch(cause){setError(cause instanceof Error?cause.message:'审核队列加载失败')}}
  useEffect(()=>{void load()},[]);
  function start(item:AuditRecord,action:'approve'|'reject'){setDecision({id:item.id,action});setComment('');setError('');setNotice('')}
  async function review(){if(!decision||busy)return;if(decision.action==='reject'&&!comment.trim()){setError('驳回时必须填写明确原因。');return}setBusy(true);setError('');try{await request(`/api/admin/audits/${decision.id}/${decision.action}`,{method:'POST',body:JSON.stringify({comment:comment.trim()})});setNotice(decision.action==='approve'?'已审核通过并发布':items.find(x=>x.id===decision.id)?.entityType==='evidence'?'已驳回，作者可查看审核意见':'已驳回为草稿');setDecision(null);setComment('');await load()}catch(cause){setError(cause instanceof Error?cause.message:'审核失败')}finally{setBusy(false)}}
  return <section className="content"><PageHeader title="专家审核" description="核对数据完整性与证据来源，审核通过后才会在用户端展示。"/><Messages error={error} notice={notice}/>
    <div className="auditToolbar"><div><strong>待审核队列</strong><span>共 {filtered.length} 条</span></div><select aria-label="审核类型" value={type} onChange={event=>{setType(event.target.value as typeof type);pages.resetPage()}}><option value="all">全部类型</option><option value="species">菌种资料</option><option value="pathway">代谢通路</option><option value="evidence">文献证据</option></select></div>
    <div className="panel auditList">{pages.pageItems.map(item=><article className="auditCard" key={item.id}><div className="auditCardHeader"><div><span className="status pending_review">{item.entityType==='evidence'?'文献证据':item.entityType==='pathway'?'代谢通路':'菌种资料'}</span><strong>{item.entityName}</strong><small>提交于 {new Date(item.submittedAt).toLocaleString()}</small></div><div className="actions"><button disabled={busy} onClick={()=>start(item,'approve')}>通过</button><button disabled={busy} className="danger" onClick={()=>start(item,'reject')}>驳回</button></div></div><DetailSummary item={item}/>{decision?.id===item.id&&<div className="reviewComposer"><label><span>{decision.action==='approve'?'审核意见（可选）':'驳回原因 *'}</span><textarea autoFocus rows={3} value={comment} onChange={event=>setComment(event.target.value)} placeholder={decision.action==='approve'?'说明证据核验结果':'指出需要补充或修正的内容'}/></label><div className="actions"><button onClick={()=>{setDecision(null);setComment('')}}>取消</button><button className={decision.action==='reject'?'danger':'primary'} disabled={busy||decision.action==='reject'&&!comment.trim()} onClick={()=>void review()}>{busy?'处理中…':decision.action==='approve'?'确认通过并发布':'确认驳回'}</button></div></div>}</article>)}{!filtered.length&&<div className="empty">当前类型没有待审核数据。</div>}<Pagination page={pages.page} pageCount={pages.pageCount} total={filtered.length} onPage={pages.setPage}/></div>
  </section>;
}
