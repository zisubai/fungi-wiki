import { fireEvent, render, screen } from '@testing-library/react';
import { expect, it, vi } from 'vitest';
import { Paper, ReadingLinks } from './ReadingLinks';
import type { Species } from '../../types';

vi.mock('../../api', () => ({ request: async () => ({items:[{id:'1',name:'糖酵解途径'},{id:'2',name:'其他'}]}) }));

it('只标出文献提及的通路并提供原始出处', async () => {
  const paper = {id:'abc', title:'糖酵解综述', authors:'A', journal:'J', publicationYear:2025, doi:'10.1234/abc', pmid:'123', conclusion:'摘要', sourceUrl:'', evidenceLevel:'A', evidenceScore:1};
  render(<><ReadingLinks species={{slug:'demo',latinName:'Demo'} as Species} papers={[paper]} />
    <Paper item={paper} slug="demo" /></>);
  expect(await screen.findByText(/糖酵解途径/)).toBeInTheDocument();
  expect(screen.queryByText(/其他/)).toBeNull();
  expect(screen.getByText(/DOI/)).toHaveAttribute('href','https://doi.org/10.1234/abc');
  expect(screen.getByText(/PubMed/)).toHaveAttribute('href','https://pubmed.ncbi.nlm.nih.gov/123/');
  fireEvent.click(screen.getByText('复制引用'));
  expect(await screen.findByText(/请手动复制|已复制/)).toBeInTheDocument();
});
