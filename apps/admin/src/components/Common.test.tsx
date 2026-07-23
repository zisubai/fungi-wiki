import { fireEvent, render, screen } from '@testing-library/react';
import { describe, expect, it } from 'vitest';
import { Pagination, usePagination } from './Common';

function ExampleList() {
  const pages = usePagination(Array.from({ length: 12 }, (_, index) => `项目 ${index + 1}`), 10);
  return <><div>{pages.pageItems.map((item) => <span key={item}>{item}</span>)}</div><Pagination {...pages} /></>;
}

describe('pagination', () => {
  it('只展示当前页并可切换到下一页', () => {
    render(<ExampleList />);
    expect(screen.getByText('项目 1')).toBeInTheDocument();
    expect(screen.queryByText('项目 11')).not.toBeInTheDocument();
    expect(screen.getByText('第 1 / 2 页 · 共 12 条')).toBeInTheDocument();

    fireEvent.click(screen.getByRole('button', { name: '下一页' }));
    expect(screen.queryByText('项目 1')).not.toBeInTheDocument();
    expect(screen.getByText('项目 11')).toBeInTheDocument();
    expect(screen.getByText('项目 12')).toBeInTheDocument();
  });
});
