import { fireEvent, render, screen } from '@testing-library/react';
import { expect, it, vi } from 'vitest';
import type { Evidence } from '../../types';
import { SharedSources, citation, Sources } from './Sources';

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
