import { fireEvent, render, screen } from '@testing-library/react';
import { expect, it, vi } from 'vitest';
import type { Evidence } from '../../types';
import { SharedSources, citation, Sources, toRIS } from './Sources';

it('核对 DOI、PubMed 和引用文本，拒绝不安全的原文地址', async () => {
  const item = {id:'one',title:'文章甲',authors:'Li',publicationYear:2024,doi:'https://doi.org/10.1234/test',pmid:'1234',sourceUrl:'javascript:alert(1)'} as Evidence;
  expect(citation(item).links.map(link => link.href)).toEqual(['https://doi.org/10.1234/test','https://pubmed.ncbi.nlm.nih.gov/1234/']);
  render(<Sources items={[item, { ...item, id:'two', title:'文章乙', authors:'Tan' }]} />);
  fireEvent.change(screen.getByLabelText('筛选文献'), { target: { value:'Li' } });
  expect(screen.queryByText('文章乙')).not.toBeInTheDocument();
  const writeText = vi.fn().mockResolvedValue(undefined);
  vi.stubGlobal('navigator', { ...navigator, clipboard: { writeText } });
  try {
    fireEvent.click(screen.getByText('复制引用'));
    expect(await screen.findByText('引用已复制')).toBeVisible();
    expect(writeText).toHaveBeenCalledWith('Li. 文章甲. 2024. DOI 10.1234/test. PMID 1234');
  } finally { vi.unstubAllGlobals(); }
});

vi.mock('../../api', () => ({ request: async () => ({ items: [
  { id: '1', name: '同一来源', sourceUrl: 'https://example.org/paper' },
  { id: '2', name: '另一来源', sourceUrl: 'https://example.org/paper/other' },
] }) }));

it('同源链接只按完整地址匹配', async () => {
  render(<SharedSources items={[{ id: 'a', sourceUrl: 'https://example.org/paper' } as Evidence]} />);
  expect(await screen.findByText('同一来源')).toHaveAttribute('href', '/pathways?q=' + encodeURIComponent('同一来源') + '#pathway-1');
  expect(screen.queryByText('另一来源')).not.toBeInTheDocument();
});

it('按文献记录去重导出，保留全部证据，避免多行标题注入字段', () => {
  const paper = { id: '1', literatureId: 'a', title: '研究\nER  -', authors: 'Li, J;吴', doi: 'doi:10.1234/test', sourceUrl: 'javascript:x' } as Evidence;
  const items = [paper, { ...paper, id: '2' }, { id: '3', title: '其他' } as Evidence];
  render(<Sources items={items} />);
  expect(screen.getByText('当前显示 2 条文献记录，3 条证据')).toBeVisible();
  const ris = toRIS(items);
  expect(ris.match(/^ER  -/gm)).toHaveLength(2);
  expect(ris).toContain('AU  - Li, J\r\nAU  - 吴\r\nDO  - 10.1234/test');
  expect(ris).not.toContain('javascript:');
  fireEvent.change(screen.getByLabelText('筛选文献'), { target: { value: '研究' } });
  expect(screen.getByText('当前显示 1 条文献记录，2 条证据')).toBeVisible();
});

it('分类资料保留可访问的来源，排除在论文计数和 RIS 导出之外', () => {
  const record = { id: 't', title: '分类记录', isTaxonomy: true, sourceUrl: 'https://www.ncbi.nlm.nih.gov/Taxonomy/' } as Evidence;
  const paper = { id: 'p', title: '论文甲' } as Evidence;
  render(<Sources items={[record, paper]} />);
  expect(screen.getByText('当前显示 1 条文献记录，1 条证据')).toBeVisible();
  expect(toRIS([record, paper])).toEqual(toRIS([paper]));
  fireEvent.change(screen.getByLabelText('筛选文献'), { target: { value: '分类记录' } });
  expect(screen.getByText('分类记录')).toHaveAttribute('href', record.sourceUrl);
  expect(screen.queryByText(/导出当前文献/)).toBeNull();
});
