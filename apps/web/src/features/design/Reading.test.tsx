import { fireEvent, render, screen, waitFor } from '@testing-library/react';
import { afterEach, expect, it, vi } from 'vitest';
import type { DesignProject } from '../../types';
import { ReadingList, pendingReference, referenceQuery } from './Reading';

const { api } = vi.hoisted(() => ({ api: vi.fn() }));
vi.mock('../../api', () => ({ request: api }));
const project = { id: 'p', name: '笔记', status: 'draft' } as DesignProject;
const ref = { kind: 'evidence' as const, targetId: 'b1000000-0000-4000-8000-000000000009' };
const item = { ...ref, id: 'e', projectId: 'p', title: '论文一', locator: 'example', note: '' };
afterEach(() => {
  history.replaceState({}, '', '/');
  api.mockReset();
  vi.restoreAllMocks();
});

it('核对来源、保存资料、编辑和移除笔记', async () => {
  history.replaceState({}, '', '/designs?' + referenceQuery(ref));
  expect(pendingReference()).toEqual(ref);
  api.mockResolvedValueOnce({ items: [] }).mockResolvedValueOnce({ title: item.title })
    .mockResolvedValueOnce(undefined).mockResolvedValueOnce({ items: [item] });
  const select = vi.fn();
  render(<ReadingList projects={[project]} selected="" onSelect={select} />);
  const save = screen.getByText('确认保存');
  await waitFor(() => expect(save).toBeEnabled());
  fireEvent.click(save);
  const note = await screen.findByLabelText('论文一的笔记');
  expect(api).toHaveBeenCalledWith('/api/me/reading/p', { method: 'POST', body: JSON.stringify(ref) });
  expect(location.search).toBe('');
  expect(screen.getByRole('link', {name: /论文一/})).toHaveAttribute('href', '/species/example#evidence-' + ref.targetId);
  fireEvent.change(note, { target: {value:'第六页'} });
  fireEvent.click(screen.getByText('保存笔记'));
  await screen.findByText('已保存');
  expect(api).toHaveBeenCalledWith('/api/me/reading/e', {method:'PATCH', body: '{"note":"第六页"}'});
  const search = screen.getByLabelText('查找项目资料');
  fireEvent.change(search, { target: { value: '不存在' } });
  expect(note).not.toBeVisible();
  fireEvent.change(search, { target: { value: '第六页' } });
  expect(note).toBeVisible();
  vi.spyOn(window, 'confirm').mockReturnValue(true);
  fireEvent.click(screen.getByText('移除资料'));
  await waitFor(() => expect(note).not.toBeInTheDocument());
  expect(api).toHaveBeenCalledWith('/api/me/reading/e', { method: 'DELETE' });
});

it('阻止重复添加并保留通路原文入口', async () => {
  history.replaceState({}, '', '/designs?' + referenceQuery(ref));
  api.mockResolvedValueOnce({ items: [item, { ...item, id: 'w', kind: 'pathway', title: '阅读示例' }] })
    .mockResolvedValueOnce({ title: item.title });
  render(<ReadingList projects={[project]} selected="p" onSelect={vi.fn()} />);
  expect(await screen.findByText('已在此项目中')).toBeDisabled();
  expect(screen.getByRole('link', { name: /阅读示例/ })).toHaveAttribute('href', '/pathways?q=example#pathway-' + ref.targetId);
  fireEvent.click(screen.getByText('取消'));
  expect(location.search).toBe('');
});
