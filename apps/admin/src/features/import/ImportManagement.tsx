import { FormEvent, useEffect, useState } from 'react';
import { request } from '../../api';
import { Messages, PageHeader, Pagination, usePagination } from '../../components/Common';
import type { ImportBatch, ListResponse } from '../../types';

export function ImportManagement() {
  const [file, setFile] = useState<File | null>(null);
  const [uploading, setUploading] = useState(false);
  const [collecting, setCollecting] = useState(false);
  const [result, setResult] = useState<ImportBatch | null>(null);
  const [history, setHistory] = useState<ImportBatch[]>([]);
  const [error, setError] = useState('');
  const [notice, setNotice] = useState('');
  const historyPages = usePagination(history, 10);
  const resultPages = usePagination(result?.rows ?? [], 20);

  async function loadHistory() {
    try {
      const data = await request<ListResponse<ImportBatch>>('/api/admin/imports?limit=20');
      setHistory(data.items);
    } catch (e) { setError(e instanceof Error ? e.message : '导入记录加载失败'); }
  }

  useEffect(() => { void loadHistory(); }, []);

  async function upload(event: FormEvent) {
    event.preventDefault();
    if (!file) { setError('请选择 CSV 或 XLSX 文件'); return; }
    setUploading(true); setError(''); setNotice('');
    const body = new FormData(); body.append('file', file);
    try {
      const data = await request<ImportBatch>('/api/admin/imports/species', { method: 'POST', body });
      setResult(data);
      setNotice(`导入完成：成功 ${data.successRows} 行，失败 ${data.failedRows} 行。成功数据已进入待审核队列。`);
      await loadHistory();
    } catch (e) { setError(e instanceof Error ? e.message : '导入失败'); }
    finally { setUploading(false); }
  }

  async function collectNCBI() {
    setCollecting(true); setError(''); setNotice('');
    try {
      const data = await request<ImportBatch>('/api/admin/imports/ncbi-fungi', { method: 'POST', body: JSON.stringify({ limit: 500 }) });
      setResult(data);
      setNotice(`NCBI 采集完成：新增 ${data.successRows} 条，跳过重复 ${data.skippedRows || 0} 条，冲突 ${data.conflictRows} 条，失败 ${data.failedRows} 条。新增数据已进入待审核区。`);
      await loadHistory();
    } catch (e) { setError(e instanceof Error ? e.message : 'NCBI 采集失败'); }
    finally { setCollecting(false); }
  }

  function downloadTemplate() {
    const headers = ['slug','latin_name','chinese_name','aliases','strain_number','organism_type','source_environment','safety_level','is_model_organism','summary','function_tags','medium_name','temperature_min','temperature_max','ph_min','ph_max','oxygen_requirement','culture_time','external_source','external_id','source_url','original_summary','localized_summary','retrieved_at'];
    const example = ['saccharomyces-demo','Saccharomyces demo','示例酵母','旧名称；常用名','CGMCC 1.1','fungi','发酵环境','BSL-1','否','待审核示例数据','fermentation','YPD','25','30','5.0','6.5','兼性厌氧','24 h','用户资料','LOCAL-001','https://example.org/species/LOCAL-001','Original English summary','中文待审摘要','2026-08-03T00:00:00Z'];
    const url = URL.createObjectURL(new Blob([`\uFEFF${headers.join(',')}\n${example.join(',')}\n`], { type: 'text/csv;charset=utf-8' }));
    const link = document.createElement('a'); link.href = url; link.download = 'species-import-template.csv'; link.click(); URL.revokeObjectURL(url);
  }

  return <section className="content">
    <PageHeader title="批量导入" description="上传 CSV 或 Excel，逐行校验后进入数据审核流程。" action={<button className="primary" onClick={downloadTemplate}>下载 CSV 模板</button>} />
    <Messages error={error} notice={notice} />
    <section className="importGrid"><div><form className="panel uploadPanel" onSubmit={upload}><h3>上传菌种数据</h3><p>支持 .csv、.xlsx、.xlsm，最大 10MB、5000 行。权威分类字段与现有数据冲突时不会覆盖，而会进入冲突审核。</p><label className="filePicker"><input type="file" accept=".csv,.xlsx,.xlsm" onChange={(e) => setFile(e.target.files?.[0] ?? null)} /><span>{file?.name ?? '选择文件'}</span></label><button className="primary full" disabled={uploading}>{uploading ? '解析导入中…' : '开始导入并提交审核'}</button></form><section className="panel uploadPanel"><h3>权威数据库采集</h3><p>从 NCBI Taxonomy 采集 500 个真菌物种，保存 TaxID、分类层级、英文原始记录、中文待审摘要、来源链接与采集时间。</p><button type="button" className="primary full" disabled={collecting} onClick={() => void collectNCBI()}>{collecting ? '正在连接 NCBI 并入库…' : '采集 NCBI 真菌数据'}</button></section></div>
      <div className="panel"><div className="panelTitle"><h3>最近导入</h3><span>{history.length} 个批次</span></div><div className="batchList">{historyPages.pageItems.map((batch) => <article key={batch.id}><div><strong>{batch.sourceFilename}</strong><small>{batch.sourceType || 'file'} · {new Date(batch.createdAt).toLocaleString()}</small></div><span className={batch.failedRows || batch.conflictRows ? 'countWarning' : 'countSuccess'}>{batch.successRows} 新增 / {batch.skippedRows || 0} 跳过 / {batch.conflictRows || 0} 冲突 / {batch.failedRows} 失败</span></article>)}{!history.length && <div className="empty">暂无导入记录。</div>}</div><Pagination {...historyPages} /></div>
    </section>
    {result?.rows && <section className="panel importResult"><div className="panelTitle"><h3>本次逐行结果</h3><span>{result.totalRows} 行</span></div><div className="tableWrap"><table><thead><tr><th>行号</th><th>Slug</th><th>结果</th><th>问题</th></tr></thead><tbody>{resultPages.pageItems.map((row) => <tr key={row.rowNumber}><td>{row.rowNumber}</td><td><code>{row.slug || '-'}</code></td><td>{row.status === 'imported' ? '已导入待审核' : row.status === 'skipped' ? '重复已跳过' : row.status === 'conflict' ? '冲突待处理' : '失败'}</td><td className="rowErrors">{row.errors?.join('；') || '-'}</td></tr>)}</tbody></table></div><Pagination {...resultPages} /></section>}
  </section>;
}
