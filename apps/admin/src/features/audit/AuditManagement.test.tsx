import { fireEvent, render, screen, waitFor } from '@testing-library/react';
import { beforeEach, describe, expect, it, vi } from 'vitest';

const { requestMock } = vi.hoisted(() => ({ requestMock: vi.fn() }));
vi.mock('../../api', () => ({ request: requestMock }));
import { AuditManagement } from './AuditManagement';

describe('AuditManagement', () => {
  beforeEach(() => {
    requestMock.mockReset();
    let loads = 0;
    requestMock.mockImplementation((path: string) => {
      if (path === '/api/admin/audits?status=pending') {
        loads += 1;
        return Promise.resolve({ items: loads === 1 ? [{ id: 'audit-1', entityType:'pathway', entityId: 'pathway-1', entityName: '糖酵解途径', action: 'publish', status: 'pending', comment: '', details:{category:'中心碳代谢',inputs:['葡萄糖'],outputs:['丙酮酸'],evidenceSummary:'证据完整',source:'KEGG:map00010'}, submittedAt: '2026-01-01' }] : [] });
      }
      return Promise.resolve(undefined);
    });
  });

  it('审核通过后发布并刷新待审列表', async () => {
    render(<AuditManagement />);
    expect(await screen.findByText('代谢通路')).toBeInTheDocument();
    expect(screen.getByText('KEGG:map00010')).toBeInTheDocument();
    fireEvent.click(screen.getByRole('button', { name: '通过' }));
    fireEvent.change(screen.getByLabelText('审核意见（可选）'), { target:{ value:'证据完整' } });
    fireEvent.click(screen.getByRole('button', { name: '确认通过并发布' }));
    await waitFor(() => expect(requestMock).toHaveBeenCalledWith('/api/admin/audits/audit-1/approve', { method: 'POST', body: JSON.stringify({ comment: '证据完整' }) }));
    expect(await screen.findByText('已审核通过并发布')).toBeInTheDocument();
    expect(await screen.findByText('当前类型没有待审核数据。')).toBeInTheDocument();
  });

  it('驳回必须填写原因', async () => {
    render(<AuditManagement />);
    fireEvent.click(await screen.findByRole('button', { name:'驳回' }));
    const confirm=screen.getByRole('button', { name:'确认驳回' });
    expect(confirm).toBeDisabled();
    fireEvent.change(screen.getByLabelText('驳回原因 *'), { target:{ value:'需要补充来源文献' } });
    fireEvent.click(confirm);
    await waitFor(()=>expect(requestMock).toHaveBeenCalledWith('/api/admin/audits/audit-1/reject',{method:'POST',body:JSON.stringify({comment:'需要补充来源文献'})}));
  });
});

it('专家按文献筛选并查看来源和结论', async () => {
  requestMock.mockResolvedValueOnce({ items: [{ id:'a', entityType:'evidence', entityName:'示例条目', submittedAt:'2026-12-01',
    details:{ title:'示例引用', doi:'10.1234/sample', conclusion:'摘要说明', evidenceScore:60, evidenceLevel:'medium' } }] });
  render(<AuditManagement />);
  fireEvent.change(screen.getByLabelText('审核类型'), { target:{ value:'evidence' } });
  expect(await screen.findByText('示例引用')).toBeVisible();
  expect(screen.getByText('10.1234/sample')).toHaveAttribute('href','https://doi.org/10.1234/sample');
  expect(screen.getByText('摘要说明')).toBeVisible();
});
