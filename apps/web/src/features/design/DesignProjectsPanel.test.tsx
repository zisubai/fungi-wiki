import { fireEvent, render, screen, waitFor } from '@testing-library/react';
import { beforeEach, describe, expect, it, vi } from 'vitest';

const { requestMock } = vi.hoisted(() => ({ requestMock: vi.fn() }));
vi.mock('../../api', () => ({ request: requestMock }));
import { DesignProjectsPanel } from './DesignProjectsPanel';

const user = { id: 'user-1', email: 'user@example.com', displayName: '研究员', role: 'member' };
const project = { id: 'project-1', name: '乳酸设计', targetType: 'product', targetValue: 'L-乳酸', objective: '', chassisSpeciesId: 'species-1', chassisLatinName: 'Bacillus subtilis', status: 'draft', riskLevel: 'low', riskSummary: '', notes: '', createdAt: '2026-07-28', updatedAt: '2026-07-28' };

describe('DesignProjectsPanel', () => {
  beforeEach(() => {
    requestMock.mockReset().mockImplementation((path: string, options?: RequestInit) => {
      if (path === '/api/me/design-projects' && !options) return Promise.resolve({ items: [project] });
      if (path.startsWith('/api/search?')) return Promise.resolve({ items: [{ id: 'species-1', latinName: 'Bacillus subtilis', chineseName: '枯草芽孢杆菌', isModelOrganism: true, status: 'published' }] });
      if (path === '/api/pathways') return Promise.resolve({ items: [{ id:'pathway-1',name:'糖酵解途径',category:'中心碳代谢',inputCompounds:['葡萄糖'],outputCompounds:['丙酮酸'],status:'published' }] });
      if (path === '/api/me/design-projects/project-1/pathways' && !options) return Promise.resolve({ items: [] });
      if (path === '/api/me/design-projects/project-1/pathways' && options?.method === 'PUT') return Promise.resolve({ id:'pathway-1' });
      if (path === '/api/me/design-projects' && options?.method === 'POST') return Promise.resolve(project);
      if (path === '/api/me/design-projects/project-1' && options?.method === 'DELETE') return Promise.resolve(undefined);
      return Promise.resolve(project);
    });
  });

  it('未登录时提示先登录', () => {
    render(<DesignProjectsPanel user={null} />);
    expect(screen.getByText('登录后创建设计项目')).toBeInTheDocument();
  });

  it('默认只填名称就能创建阅读项目', async () => {
    render(<DesignProjectsPanel user={user} />);
    await screen.findByText('乳酸设计');
    expect(screen.queryByLabelText('目标内容 *')).not.toBeInTheDocument();
    fireEvent.change(screen.getByLabelText('项目名称 *'), { target: { value: '阅读笔记' } });
    fireEvent.click(screen.getByText('创建草稿'));
    await waitFor(() => expect(requestMock).toHaveBeenCalledWith('/api/me/design-projects',
      expect.objectContaining({ method: 'POST', body: expect.stringContaining('"targetType":"reading"') })));
  });

  it('创建目标产物设计草稿', async () => {
    render(<DesignProjectsPanel user={user} />);
    await screen.findByText('乳酸设计');
    fireEvent.change(screen.getByLabelText('项目名称 *'), { target: { value: '新乳酸项目' } });
    fireEvent.change(screen.getByLabelText('目标类型 *'), { target: { value: 'product' } });
    fireEvent.change(screen.getByLabelText('目标内容 *'), { target: { value: 'L-lactic acid' } });
    fireEvent.change(screen.getByLabelText('候选底盘菌'), { target: { value: 'species-1' } });
    fireEvent.click(screen.getByRole('button', { name: '创建草稿' }));
    await waitFor(() => expect(requestMock).toHaveBeenCalledWith('/api/me/design-projects', expect.objectContaining({ method: 'POST' })));
    const call = requestMock.mock.calls.find(([path, options]) => path === '/api/me/design-projects' && options?.method === 'POST');
    expect(JSON.parse(String(call?.[1]?.body))).toEqual(expect.objectContaining({ name: '新乳酸项目', targetType: 'product', targetValue: 'L-lactic acid', chassisSpeciesId: 'species-1' }));
  });

  it('删除自己的设计草稿', async () => {
    render(<DesignProjectsPanel user={user} />);
    await screen.findByText('乳酸设计');
    const confirm = vi.spyOn(window, 'confirm').mockReturnValueOnce(false).mockReturnValueOnce(true);
    fireEvent.click(screen.getByRole('button', { name: '删除' }));
    expect(requestMock).not.toHaveBeenCalledWith('/api/me/design-projects/project-1', { method: 'DELETE' });
    fireEvent.click(screen.getByRole('button', { name: '删除' }));
    confirm.mockRestore();
    await waitFor(() => expect(requestMock).toHaveBeenCalledWith('/api/me/design-projects/project-1', { method: 'DELETE' }));
  });

  it('把公开通路关联到设计项目', async () => {
    render(<DesignProjectsPanel user={user} />);
    await screen.findByText('乳酸设计');
    fireEvent.click(screen.getByRole('button', { name: '通路' }));
    await screen.findByText('添加公开通路');
    fireEvent.click(screen.getByRole('button', { name: /糖酵解途径/ }));
    await waitFor(() => expect(requestMock).toHaveBeenCalledWith('/api/me/design-projects/project-1/pathways', { method:'PUT', body:JSON.stringify({pathwayId:'pathway-1',role:'candidate',notes:''}) }));
  });

  it('筛选候选通路并维护已关联通路角色', async () => {
    const linkedPathway = { id:'pathway-1', name:'糖酵解途径', category:'中心碳代谢', inputCompounds:['葡萄糖'], outputCompounds:['丙酮酸'], status:'published', role:'candidate' };
    requestMock.mockImplementation((path: string, options?: RequestInit) => {
      if (path === '/api/me/design-projects' && !options) return Promise.resolve({ items: [project] });
      if (path.startsWith('/api/search?')) return Promise.resolve({ items: [] });
      if (path === '/api/pathways') return Promise.resolve({ items: [linkedPathway, { ...linkedPathway, id:'pathway-2', name:'乳酸发酵', category:'发酵代谢', outputCompounds:['乳酸'] }] });
      if (path === '/api/me/design-projects/project-1/pathways' && !options) return Promise.resolve({ items: [linkedPathway] });
      return Promise.resolve(undefined);
    });

    render(<DesignProjectsPanel user={user} />);
    await screen.findByText('乳酸设计');
    fireEvent.click(screen.getByRole('button', { name: '通路' }));
    const role = await screen.findByLabelText('糖酵解途径的项目角色');
    fireEvent.change(role, { target: { value: 'primary' } });
    await waitFor(() => expect(requestMock).toHaveBeenCalledWith('/api/me/design-projects/project-1/pathways', {
      method:'PUT', body:JSON.stringify({ pathwayId:'pathway-1', role:'primary', notes:'' }),
    }));

    fireEvent.change(screen.getByLabelText('筛选候选通路'), { target: { value: '乳酸' } });
    expect(screen.getByRole('button', { name: /乳酸发酵/ })).toBeInTheDocument();
    fireEvent.click(screen.getByRole('button', { name: '移除' }));
    await waitFor(() => expect(requestMock).toHaveBeenCalledWith('/api/me/design-projects/project-1/pathways/pathway-1', { method:'DELETE' }));
    expect(await screen.findByText('通路已从项目移除。')).toBeInTheDocument();
  });
});
