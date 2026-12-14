import { fireEvent, render, screen, waitFor } from '@testing-library/react';
import { expect, it, vi } from 'vitest';
import { request } from '../../api';
import { DesignProjectsPanel } from './DesignProjectsPanel';
import { projectLink } from './legacyReading';

vi.mock('../../api', () => ({ request: vi.fn() }));

it('已有项目追加资料，标记已读后保存，不重复导入', async () => {
  const project = {id:'p', name:'已有笔记', notes:'上次进度', targetType:'function', targetValue:'阅读', objective:''};
  vi.mocked(request).mockImplementation(async url => ({
    items: url === '/api/me/design-projects' ? [project] : []
  }));
  window.history.replaceState({}, '', projectLink('文献一','/species/demo#paper-a'));
  render(<DesignProjectsPanel user={{id:'1', email:'reader@example.com', displayName:'阅读',role:'user'}} />);
  const select = screen.getByLabelText(/保存到/);
  await screen.findByRole('option', {name:'已有笔记'});
  fireEvent.change(select, {target:{value:'p'}});
  fireEvent.click(screen.getByRole('checkbox'));
  expect(screen.getByDisplayValue('上次进度')).toBeInTheDocument();
  project.notes = '上次进度\n- [x] [文献一](/species/demo#paper-a)';
  fireEvent.click(screen.getByText('保存修改'));
  await waitFor(() => expect(request).toHaveBeenCalledWith('/api/me/design-projects/p', {
    method:'PUT', body:expect.stringContaining('[x] [文献一]')
  }));
  await screen.findByText('设计项目已更新。');
  fireEvent.click(screen.getByText('编辑'));
  expect(screen.getByRole('checkbox')).toBeChecked();
  fireEvent.click(screen.getByText('移除'));
  expect(screen.queryByRole('checkbox')).toBeNull();
  fireEvent.click(screen.getByText('取消'));
});
