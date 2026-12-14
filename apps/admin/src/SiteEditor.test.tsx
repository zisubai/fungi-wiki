import { fireEvent, render, screen, waitFor } from '@testing-library/react';
import { expect, it, vi } from 'vitest';
import { defaults } from '../../../packages/ui/src/site';
import { SiteEditor } from './SiteEditor';

const request = vi.hoisted(() => vi.fn());
vi.mock('./api', () => ({ request }));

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
