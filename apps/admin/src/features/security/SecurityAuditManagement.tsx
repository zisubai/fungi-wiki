import { FormEvent, useEffect, useState } from 'react';
import { download, request } from '../../api';
import { Messages, PageHeader, Pagination } from '../../components/Common';
import type { SecurityEvent, SecurityEventPage, SecurityIntegrityResult } from '../../types';

const eventLabels: Record<string, string> = { authentication: '身份认证', registration: '账号注册', admin_write: '后台写操作', rate_limited: '请求限流', security_export: '审计导出' };
const outcomeLabels: Record<string, string> = { success: '成功', failure: '失败', blocked: '已阻断' };

export function SecurityAuditManagement() {
  const [items, setItems] = useState<SecurityEvent[]>([]);
  const [eventType, setEventType] = useState('');
  const [outcome, setOutcome] = useState('');
  const [error, setError] = useState('');
  const [page, setPage] = useState(1);
  const [total, setTotal] = useState(0);
  const [integrity, setIntegrity] = useState<SecurityIntegrityResult | null>(null);
  const [checking, setChecking] = useState(false);
  const pageSize = 15;
  const pageCount = Math.max(1, Math.ceil(total / pageSize));

  async function load(nextPage = page, nextType = eventType, nextOutcome = outcome) {
    setError('');
    const query = new URLSearchParams({ limit: String(pageSize), offset: String((nextPage - 1) * pageSize) });
    if (nextType) query.set('eventType', nextType);
    if (nextOutcome) query.set('outcome', nextOutcome);
    try {
      const data = await request<SecurityEventPage>(`/api/admin/security-events?${query}`);
      setItems(data.items);
      setTotal(data.total);
      setPage(nextPage);
    } catch (cause) {
      setError(cause instanceof Error ? cause.message : '安全事件加载失败');
    }
  }

  useEffect(() => { void load(1, '', ''); }, []);
  function submit(event: FormEvent) { event.preventDefault(); void load(1); }
  function changePage(nextPage: number) { void load(nextPage); }
  async function exportCSV() {
    const query = new URLSearchParams();
    if (eventType) query.set('eventType', eventType);
    if (outcome) query.set('outcome', outcome);
    try { await download(`/api/admin/security-events/export${query.size ? `?${query}` : ''}`, `security-events-${new Date().toISOString().slice(0, 10)}.csv`); }
    catch (cause) { setError(cause instanceof Error ? cause.message : '安全事件导出失败'); }
  }
  async function verifyIntegrity() {
    setChecking(true); setError('');
    try { setIntegrity(await request<SecurityIntegrityResult>('/api/admin/security-events/integrity')); }
    catch (cause) { setError(cause instanceof Error ? cause.message : '完整性校验失败'); }
    finally { setChecking(false); }
  }

  return <section className="content">
    <PageHeader title="安全审计" description="查看认证、后台写操作和限流事件；日志不保存密码或请求正文。" action={<><button onClick={() => void verifyIntegrity()} disabled={checking}>{checking ? '校验中…' : '校验完整性'}</button><button className="primary" onClick={() => void exportCSV()}>导出 CSV</button></>} />
    <Messages error={error} notice="" />
    {integrity && <div className={integrity.valid ? 'message success' : 'message error'} role="status">{integrity.valid ? `哈希链完整，共校验 ${integrity.checkedEvents} 条事件。` : `发现审计链异常，首个异常事件：${integrity.brokenEventId || '未知'}。`}</div>}
    <form className="toolbar compactToolbar securityFilters" onSubmit={submit}>
      <select aria-label="安全事件类型" value={eventType} onChange={(event) => setEventType(event.target.value)}>
        <option value="">全部事件</option><option value="authentication">身份认证</option><option value="registration">账号注册</option><option value="admin_write">后台写操作</option><option value="rate_limited">请求限流</option><option value="security_export">审计导出</option>
      </select>
      <select aria-label="安全事件结果" value={outcome} onChange={(event) => setOutcome(event.target.value)}>
        <option value="">全部结果</option><option value="success">成功</option><option value="failure">失败</option><option value="blocked">已阻断</option>
      </select>
      <button className="primary">查询</button>
    </form>
    <div className="panel tablePanel"><div className="panelTitle"><h3>安全事件</h3><span>{total} 条</span></div><div className="tableWrap"><table><thead><tr><th>时间</th><th>事件</th><th>结果</th><th>操作</th><th>操作者</th><th>客户端 IP</th><th>请求 ID</th></tr></thead><tbody>{items.map((item) => <tr key={item.id}><td>{new Date(item.createdAt).toLocaleString()}</td><td>{eventLabels[item.eventType] ?? item.eventType}</td><td><span className={item.outcome === 'success' ? 'countSuccess' : 'countWarning'}>{outcomeLabels[item.outcome] ?? item.outcome}</span></td><td><code>{item.action}</code></td><td>{item.actorEmail || '-'}</td><td>{item.clientIp || '-'}</td><td><code>{item.requestId || '-'}</code></td></tr>)}</tbody></table></div>{!items.length && <div className="empty">暂无安全事件。</div>}<Pagination page={page} pageCount={pageCount} total={total} onPage={changePage} /></div>
  </section>;
}
