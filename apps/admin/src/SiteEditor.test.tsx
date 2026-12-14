import { fireEvent, render, screen, waitFor } from '@testing-library/react';
import { expect, it, vi } from 'vitest';
import { defaults } from '../../../packages/ui/src/site';
import { SiteEditor } from './SiteEditor';

const request = vi.hoisted(() => vi.fn());
vi.mock('./api', () => ({
  request: (path: string, options?: RequestInit) => path === '/api/site/stats'
    ? Promise.resolve({ species: 100, functions: 6, evidences: 122, pathways: 3 })
    : options ? request(path, options) : request(path),
}));

it('运营人员可编辑和保存草稿，不能发布', async () => {
  const content = { ...defaults, title: '菌物' };
  request.mockResolvedValueOnce({ history: [], content: null })
    .mockResolvedValueOnce({ id: 1 })
    .mockResolvedValueOnce({ history: [{ id: 1, published: false }], content });
  render(<SiteEditor canPublish={false} onDirty={vi.fn()} />);
  fireEvent.change(await screen.findByLabelText('首页标题'), { target: { value: content.title } });
  expect(screen.getByText('菌物')).toBeInTheDocument();
  expect(screen.queryByText('发布首页')).not.toBeInTheDocument();
  fireEvent.click(screen.getByText('保存草稿'));
  await waitFor(() => expect(screen.getByRole('status')).toHaveTextContent('草稿已保存'));
  expect(JSON.parse(request.mock.calls[1][1].body)).toEqual({ base: 0, publish: false, content });
});

it('管理员载入旧版本后仍需确认才能发布', async () => {
  request.mockResolvedValueOnce({ history: [{ id: 2, published: true }], content: defaults })
    .mockResolvedValueOnce({ ...defaults, title: '历史标题' });
  render(<SiteEditor canPublish onDirty={vi.fn()} />);
  fireEvent.click(await screen.findByText('历史'));
  fireEvent.click(screen.getByText(/V2 · 发布/));
  expect(await screen.findByText('历史标题')).toBeInTheDocument();
  const confirm = vi.spyOn(window,'confirm').mockReturnValue(false);
  fireEvent.click(screen.getByText('发布首页'));
  expect(confirm).toHaveBeenCalled();
  expect(request).toHaveBeenLastCalledWith('/api/admin/site/2');
  confirm.mockRestore();
});

it('加载更早版本时保留当前编辑、线上版本号和保存基准', async () => {
  request.mockResolvedValueOnce({
    content: defaults, history: [{ id: 24, published: false }], publishedId: 2, nextBefore: 5,
  }).mockResolvedValueOnce({
    content: null, history: [{ id: 2, published: true }], nextBefore: null,
  }).mockResolvedValueOnce({ id: 25, removedFeatured: 1 })
    .mockResolvedValueOnce({ content: defaults, history: [{ id: 25 }], publishedId: 2 });
  render(<SiteEditor canPublish={false} onDirty={vi.fn()} />);
  fireEvent.change(await screen.findByLabelText('首页标题'), { target: { value: '保留标题' } });
  fireEvent.click(screen.getByText('历史'));
  expect(screen.getByText(/线上版本 V2/)).toBeInTheDocument();
  fireEvent.click(screen.getByText('加载更多历史版本'));
  expect(await screen.findByText(/V2 · 发布/)).toBeInTheDocument();
  expect(request).toHaveBeenLastCalledWith('/api/admin/site?before=5');
  expect(screen.queryByText('加载更多历史版本')).not.toBeInTheDocument();
  expect(screen.getByText('保留标题')).toBeInTheDocument();
  fireEvent.click(screen.getByText('保存草稿'));
  expect(await screen.findByRole('status')).toHaveTextContent('已移除失效推荐 1 项');
  const post = [...request.mock.calls].reverse().find(([, options]) => options?.method === 'POST');
  expect(JSON.parse(post?.[1].body)).toMatchObject({ base: 24, content: { title: '保留标题' } });
});
