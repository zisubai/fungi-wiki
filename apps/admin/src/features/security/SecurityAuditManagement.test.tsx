import { fireEvent, render, screen, waitFor } from '@testing-library/react';
import { beforeEach, describe, expect, it, vi } from 'vitest';

const { requestMock, downloadMock } = vi.hoisted(() => ({ requestMock: vi.fn(), downloadMock: vi.fn() }));
vi.mock('../../api', () => ({ request: requestMock, download: downloadMock }));
import { SecurityAuditManagement } from './SecurityAuditManagement';

describe('SecurityAuditManagement', () => {
  beforeEach(() => {
    requestMock.mockReset();
    downloadMock.mockReset().mockResolvedValue(undefined);
    requestMock.mockResolvedValue({ items: [{ id: 'event-1', eventType: 'authentication', outcome: 'failure', action: 'login', actorId: '', actorEmail: '', clientIp: '192.0.2.20', requestId: 'request-1', details: {}, createdAt: '2026-07-26T00:00:00Z' }], total: 16, limit: 15, offset: 0 });
  });

  it('按当前筛选条件导出 CSV', async () => {
    render(<SecurityAuditManagement />);
    await screen.findByText('身份认证');
    fireEvent.change(screen.getByLabelText('安全事件类型'), { target: { value: 'authentication' } });
    fireEvent.change(screen.getByLabelText('安全事件结果'), { target: { value: 'failure' } });
    fireEvent.click(screen.getByRole('button', { name: '导出 CSV' }));
    await waitFor(() => expect(downloadMock).toHaveBeenCalledWith('/api/admin/security-events/export?eventType=authentication&outcome=failure', expect.stringMatching(/^security-events-\d{4}-\d{2}-\d{2}\.csv$/)));
  });

  it('展示安全事件并按类型和结果查询', async () => {
    render(<SecurityAuditManagement />);
    expect(await screen.findByText('身份认证')).toBeInTheDocument();
    expect(screen.getByText('192.0.2.20')).toBeInTheDocument();
    fireEvent.change(screen.getByLabelText('安全事件类型'), { target: { value: 'rate_limited' } });
    fireEvent.change(screen.getByLabelText('安全事件结果'), { target: { value: 'blocked' } });
    fireEvent.click(screen.getByRole('button', { name: '查询' }));
    await waitFor(() => expect(requestMock).toHaveBeenLastCalledWith('/api/admin/security-events?limit=15&offset=0&eventType=rate_limited&outcome=blocked'));
  });

  it('使用服务端偏移量翻页', async () => {
    render(<SecurityAuditManagement />);
    await screen.findByText('16 条');
    fireEvent.click(screen.getByRole('button', { name: '下一页' }));
    await waitFor(() => expect(requestMock).toHaveBeenLastCalledWith('/api/admin/security-events?limit=15&offset=15'));
  });

  it('校验安全事件哈希链', async () => {
    requestMock
      .mockResolvedValueOnce({ items: [], total: 0, limit: 15, offset: 0 })
      .mockResolvedValueOnce({ valid: true, checkedEvents: 8, checkedAt: '2026-07-27T00:00:00Z' });
    render(<SecurityAuditManagement />);
    await screen.findByText('0 条');
    fireEvent.click(screen.getByRole('button', { name: '校验完整性' }));
    expect(await screen.findByText('哈希链完整，共校验 8 条事件。')).toBeInTheDocument();
    expect(requestMock).toHaveBeenLastCalledWith('/api/admin/security-events/integrity');
  });
});
