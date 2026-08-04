import { FormEvent, useEffect, useState } from 'react';
import { request } from '../../api';
import { Messages, PageHeader } from '../../components/Common';
import type { Pathway, PathwayPayload } from '../../types';

const empty: PathwayPayload = { code:'',name:'',category:'',description:'',inputCompounds:[],outputCompounds:[],externalDatabase:'',externalId:'',sourceUrl:'',evidenceSummary:'',status:'draft' };
const split=(value:string)=>value.split(/[，,]/).map(item=>item.trim()).filter(Boolean);
const statusLabels:Record<Pathway['status'],string>={draft:'草稿',pending_review:'待专家审核',published:'已发布',archived:'已归档'};

export function PathwayManagement(){
  const[items,setItems]=useState<Pathway[]>([]);const[query,setQuery]=useState('');const[editingID,setEditingID]=useState('');const[form,setForm]=useState<PathwayPayload>(empty);const[inputs,setInputs]=useState('');const[outputs,setOutputs]=useState('');const[error,setError]=useState('');const[notice,setNotice]=useState('');
  async function load(q=query){try{const data=await request<{items:Pathway[]}>(`/api/admin/pathways${q?`?q=${encodeURIComponent(q)}`:''}`);setItems(data.items)}catch(cause){setError(cause instanceof Error?cause.message:'通路加载失败')}}
  useEffect(()=>{void load('')},[]);
  function edit(item:Pathway){setEditingID(item.id);setForm(item);setInputs(item.inputCompounds.join('，'));setOutputs(item.outputCompounds.join('，'))}
  function reset(){setEditingID('');setForm(empty);setInputs('');setOutputs('')}
  async function submit(event:FormEvent){event.preventDefault();setError('');setNotice('');const payload={...form,inputCompounds:split(inputs),outputCompounds:split(outputs)};try{await request(editingID?`/api/admin/pathways/${editingID}`:'/api/admin/pathways',{method:editingID?'PUT':'POST',body:JSON.stringify(payload)});setNotice(editingID?'通路已更新。':'通路已创建。');reset();await load()}catch(cause){setError(cause instanceof Error?cause.message:'通路保存失败')}}
  async function remove(id:string){if(!window.confirm('确认删除该通路？'))return;try{await request(`/api/admin/pathways/${id}`,{method:'DELETE'});await load()}catch(cause){setError(cause instanceof Error?cause.message:'通路删除失败')}}
  async function submitReview(item:Pathway){if(!window.confirm(`提交“${item.name}”进行专家审核？`))return;setError('');setNotice('');try{await request(`/api/admin/audits/pathways/${item.id}/submit`,{method:'POST',body:'{}'});setNotice('已提交专家审核。');await load()}catch(cause){setError(cause instanceof Error?cause.message:'提交审核失败')}}

  return <section className="content">
    <PageHeader title="代谢通路库" description="运营人员完善通路资料并提交专家审核；审核通过后才会公开展示。" action={<button className="primary" onClick={reset}>新增通路</button>}/>
    <Messages error={error} notice={notice}/>
    <form className="toolbar" onSubmit={(event)=>{event.preventDefault();void load()}}><input aria-label="搜索通路" placeholder="名称、编码、分类或化合物" value={query} onChange={event=>setQuery(event.target.value)}/><span/><button>查询</button></form>
    <section className="mainGrid">
      <div className="panel tablePanel"><div className="panelTitle"><h3>通路列表</h3><span>{items.length} 条</span></div><div className="tableWrap"><table><thead><tr><th>通路</th><th>分类</th><th>输入 → 输出</th><th>来源</th><th>状态</th><th>操作</th></tr></thead><tbody>{items.map(item=><tr key={item.id}><td><strong>{item.name}</strong><small>{item.code}</small></td><td>{item.category||'-'}</td><td>{item.inputCompounds.join('、')||'-'} → {item.outputCompounds.join('、')||'-'}</td><td>{item.externalDatabase?`${item.externalDatabase} ${item.externalId}`:'人工整理'}</td><td><span className={`status ${item.status}`}>{statusLabels[item.status]}</span></td><td className="actions"><button disabled={item.status==='pending_review'} onClick={()=>edit(item)}>编辑</button>{(item.status==='draft'||item.status==='archived')&&<button onClick={()=>void submitReview(item)}>提交审核</button>}<button className="danger" disabled={item.status==='pending_review'} onClick={()=>void remove(item.id)}>删除</button></td></tr>)}</tbody></table></div>{!items.length&&<div className="empty">暂无通路。</div>}</div>
      <form className="panel formPanel" onSubmit={submit}><div className="panelTitle"><h3>{editingID?'编辑通路':'新增通路'}</h3>{editingID&&<button type="button" onClick={reset}>取消</button>}</div>
        <label><span>名称 *</span><input required value={form.name} onChange={e=>setForm({...form,name:e.target.value})}/></label><label><span>编码 *</span><input required value={form.code} onChange={e=>setForm({...form,code:e.target.value})}/></label><label><span>分类</span><input value={form.category} onChange={e=>setForm({...form,category:e.target.value})}/></label><label><span>输入化合物</span><input placeholder="使用逗号分隔" value={inputs} onChange={e=>setInputs(e.target.value)}/></label><label><span>输出化合物</span><input placeholder="使用逗号分隔" value={outputs} onChange={e=>setOutputs(e.target.value)}/></label><label><span>描述</span><textarea rows={3} value={form.description} onChange={e=>setForm({...form,description:e.target.value})}/></label><div className="inlineInputs"><label><span>外部数据库</span><input value={form.externalDatabase} onChange={e=>setForm({...form,externalDatabase:e.target.value})}/></label><label><span>外部编号</span><input value={form.externalId} onChange={e=>setForm({...form,externalId:e.target.value})}/></label></div><label><span>来源链接</span><input type="url" value={form.sourceUrl} onChange={e=>setForm({...form,sourceUrl:e.target.value})}/></label><label><span>证据摘要</span><textarea rows={3} value={form.evidenceSummary} onChange={e=>setForm({...form,evidenceSummary:e.target.value})}/></label><label><span>状态</span><select value={form.status} onChange={e=>setForm({...form,status:e.target.value as Pathway['status']})}><option value="draft">草稿</option><option value="pending_review" disabled>待专家审核</option><option value="published" disabled>已发布（仅审核通过后）</option><option value="archived">已归档</option></select></label><button className="primary full">保存通路</button>
      </form>
    </section>
  </section>;
}
