import { fireEvent, render, screen, waitFor } from '@testing-library/react';
import { beforeEach, describe, expect, it, vi } from 'vitest';

const { requestMock } = vi.hoisted(() => ({ requestMock: vi.fn() }));
vi.mock('../../api', () => ({ request: requestMock }));
import { ImportManagement } from './ImportManagement';

describe('ImportManagement', () => {
  beforeEach(() => {
    requestMock.mockReset();
    requestMock.mockImplementation((path: string) => {
      if (path === '/api/admin/imports/species') return Promise.resolve({ id: 'batch-1', sourceFilename: 'species.csv', sourceType: 'file', totalRows: 2, successRows: 1, conflictRows: 0, failedRows: 1, status: 'completed', createdAt: '2026-01-01', rows: [{ rowNumber: 2, slug: 'valid-row', status: 'imported' }, { rowNumber: 3, slug: '', status: 'failed', errors: ['拉丁名不能为空'] }] });
      if (path === '/api/admin/imports/ncbi-fungi') return Promise.resolve({ id: 'batch-2', sourceFilename: 'ncbi-taxonomy-fungi', sourceType: 'NCBI Taxonomy', totalRows: 500, successRows: 480, skippedRows: 10, conflictRows: 10, failedRows: 0, status: 'completed', createdAt: '2026-08-03', rows: [] });
      return Promise.resolve({ items: [] });
    });
  });

  it('上传文件并展示逐行校验结果', async () => {
    const { container } = render(<ImportManagement />);
    const input = container.querySelector('input[type="file"]') as HTMLInputElement;
    fireEvent.change(input, { target: { files: [new File(['slug,latin_name'], 'species.csv', { type: 'text/csv' })] } });
    fireEvent.click(screen.getByRole('button', { name: '开始导入并提交审核' }));
    await waitFor(() => expect(requestMock).toHaveBeenCalledWith('/api/admin/imports/species', expect.objectContaining({ method: 'POST', body: expect.any(FormData) })));
    expect(await screen.findByText('已导入待审核')).toBeInTheDocument();
    expect(screen.getByText('拉丁名不能为空')).toBeInTheDocument();
    expect(screen.getByText(/成功 1 行，失败 1 行/)).toBeInTheDocument();
  });

  it('从 NCBI 采集真菌并报告冲突', async () => {
    render(<ImportManagement />);
    fireEvent.click(screen.getByRole('button', { name: '采集 NCBI 真菌数据' }));
    await waitFor(() => expect(requestMock).toHaveBeenCalledWith('/api/admin/imports/ncbi-fungi', { method: 'POST', body: JSON.stringify({ limit: 500 }) }));
    expect(await screen.findByText(/新增 480 条，跳过重复 10 条，冲突 10 条/)).toBeInTheDocument();
  });
});
