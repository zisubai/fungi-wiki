import { fireEvent, render, screen, waitFor } from '@testing-library/react';
import { beforeEach, describe, expect, it, vi } from 'vitest';
import type { Evidence } from '../../types';

const { requestMock } = vi.hoisted(() => ({ requestMock: vi.fn() }));
vi.mock('../../api', () => ({ request: requestMock }));
import { EvidenceManagement } from './EvidenceManagement';

const species = [
  { id: 'species-1', slug: 'bacillus-test', latinName: 'Bacillus test' },
  { id: 'species-2', slug: 'yeast-test', latinName: 'Yeast test' },
];
const existingEvidence: Evidence = { id: 'evidence-1', title: 'Existing paper', authors: '', journal: 'Nature', publicationYear: 2025, doi: '', pmid: '', sourceUrl: '', conclusion: '已有结论', evidenceLevel: 'high', evidenceScore: 90 };

describe('EvidenceManagement', () => {
  let evidences: Evidence[];

  beforeEach(() => {
    evidences = [existingEvidence];
    requestMock.mockReset();
    requestMock.mockImplementation((path: string, options?: RequestInit) => {
      if (path.startsWith('/api/search?papers=taxonomy')) return Promise.resolve({ items: [species[1]], total: 51 });
      if (path === '/api/admin/species?limit=100') return Promise.resolve({ items: species });
      if (path.endsWith('/evidence-submissions')) return Promise.resolve({ items: [] });
      if (path.endsWith('/evidences') && options?.method === 'POST') return Promise.resolve({ id: 'evidence-2' });
      if (path.includes('/evidences/') && options?.method === 'DELETE') { evidences = []; return Promise.resolve(undefined); }
      if (path.endsWith('/evidences')) return Promise.resolve({ items: evidences });
      return Promise.resolve(undefined);
    });
  });

  it('将文献证据关联到当前菌种并规范化年份', async () => {
    render(<EvidenceManagement />);
    await screen.findByText('Existing paper');
    fireEvent.change(screen.getByLabelText('文献标题 *'), { target: { value: 'New paper' } });
    fireEvent.change(screen.getByLabelText('年份'), { target: { value: '2026' } });
    fireEvent.change(screen.getByLabelText('实验结论 *'), { target: { value: '支持生防功能' } });
    fireEvent.click(screen.getByRole('button', { name: '提交审核' }));

    await waitFor(() => expect(requestMock).toHaveBeenCalledWith('/api/admin/species/bacillus-test/evidences', expect.objectContaining({
      method: 'POST',
      body: expect.stringContaining('"publicationYear":2026'),
    })));
    expect(await screen.findByText('文献已提交审核，通过后才会加入证据列表。')).toBeInTheDocument();
  });

  it('切换菌种后按当前关联删除证据', async () => {
    vi.spyOn(window, 'confirm').mockReturnValue(true);
    render(<EvidenceManagement />);
    await screen.findByText('Existing paper');
    fireEvent.change(screen.getByRole('combobox', { name: '关联菌种' }), { target: { value: 'yeast-test' } });
    await waitFor(() => expect(requestMock).toHaveBeenCalledWith('/api/admin/species/yeast-test/evidences'));
    fireEvent.click(screen.getByRole('button', { name: '删除' }));
    await waitFor(() => expect(requestMock).toHaveBeenCalledWith('/api/admin/species/yeast-test/evidences/evidence-1', { method: 'DELETE' }));
    expect(await screen.findByText('暂无文献证据。')).toBeInTheDocument();
  });

  it('按已发布菌种分页检查仅有分类资料的条目', async () => {
    render(<EvidenceManagement />);
    await screen.findByText('Existing paper');
    fireEvent.change(screen.getByLabelText('文献待办'), { target: { value: 'taxonomy' } });
    expect(await screen.findByText('待补文献 51 条')).toBeVisible();
    expect(screen.getByLabelText('关联菌种')).toHaveValue('yeast-test');
    fireEvent.click(screen.getByRole('button', { name: '下一页' }));
    await waitFor(() => expect(requestMock).toHaveBeenCalledWith('/api/search?papers=taxonomy&sort=name&limit=50&offset=50'));
  });
});

it('从 DOI 链接提取编号，展示完整度，拦截冲突编号', async () => {
  requestMock.mockImplementation((path: string) => Promise.resolve({items: path.includes('limit=100') ? species : []}));
  render(<EvidenceManagement />);
  const source = await screen.findByLabelText('来源链接');
  fireEvent.change(source, { target: { value: 'https://doi.org/10.1234/ABC?ref=wiki' } });
  expect(screen.getByText('识别到 DOI · 10.1234/abc')).toBeVisible();
  expect(screen.getByText(/书目信息 1\/5/)).toBeVisible();
  fireEvent.change(screen.getByLabelText('DOI'), { target: { value: '10.1234/def' } });
  expect(screen.getByRole('alert')).toHaveTextContent('DOI 与来源链接不一致');
  expect(screen.getByRole('button', { name: '提交审核' })).toBeDisabled();
});

it('作者能从被驳回的记录恢复内容，修订后重新提交', async () => {
  requestMock.mockImplementation((path: string) => Promise.resolve({ items: path.includes('limit=100') ? species
    : path.endsWith('/evidence-submissions') ? [{ id:'a', status:'rejected', comment:'请补充作者', input:existingEvidence }] : [] }));
  render(<EvidenceManagement />);
  fireEvent.click(await screen.findByText(/最近提交/));
  expect(screen.getByText('审核意见 · 请补充作者')).toBeVisible();
  fireEvent.click(screen.getByRole('button', { name:'修改后重新提交' }));
  expect(screen.getByLabelText('文献标题 *')).toHaveValue('Existing paper');
  expect(screen.getByLabelText('年份')).toHaveValue(2025);
  fireEvent.change(screen.getByLabelText('作者'), { target: { value:'Li' } });
  fireEvent.click(screen.getByRole('button', { name:'提交审核' }));
  await waitFor(() => expect(requestMock).toHaveBeenCalledWith('/api/admin/species/bacillus-test/evidences',
    expect.objectContaining({ method:'POST', body:expect.stringContaining('"authors":"Li"') })));
});
