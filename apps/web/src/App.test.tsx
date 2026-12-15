import { defaults } from '../../../packages/ui/src/site';
import { fireEvent, render, screen, waitFor } from '@testing-library/react';
import { beforeEach, describe, expect, it, vi } from 'vitest';

const { requestMock } = vi.hoisted(() => ({ requestMock: vi.fn() }));
vi.mock('./api', () => ({ request: requestMock, getUserToken: () => '', setUserToken: vi.fn() }));
import { App } from './App';

const species = { id: 'species-1', slug: 'bacillus-test', latinName: 'Bacillus test', chineseName: '测试芽孢杆菌', strainNumber: 'CGMCC 1.1', sourceEnvironment: '土壤', safetyLevel: 'BSL-1', isModelOrganism: true, summary: '具有生防潜力', status: 'published', dataQualityScore: 90, createdAt: '2026-01-01', updatedAt: '2026-01-01' };

describe('public App', () => {
  beforeEach(() => {
    window.history.replaceState({}, '', '/');
    requestMock.mockReset();
    requestMock.mockImplementation((path: string, options?: RequestInit) => {
      if (path === '/api/site/stats') return Promise.resolve({ species: 1234, functions: 12, evidences: 402, pathways: 0 });
      if (path.startsWith('/api/search?')) return Promise.resolve({ items: [species], total: 1, limit: 10, offset: 0, semanticEnabled: true, expandedTerms: [] });
      if (path === '/api/function-tags?limit=200') return Promise.resolve({ items: [{ id: 'tag-1', name: '生防', code: 'biocontrol' }, { id: 'tag-2', name: '发酵', code: 'fermentation' }] });
      if (path === '/api/species/bacillus-test') return Promise.resolve(species);
      if (path.endsWith('/functions')) return Promise.resolve({ items: [{ functionTagId: 'tag-1', functionTagName: '生防' }] });
      if (path.endsWith('/culture-conditions')) return Promise.resolve({ items: [] });
      if (path.endsWith('/evidences')) return Promise.resolve({ items: [] });
      if (path.endsWith('/aliases')) return Promise.resolve({ items: [] });
      if (path.endsWith('/application-cases')) return Promise.resolve({ items: [] });
      if (path === '/api/auth/login') return Promise.resolve({ token: 'user-token', user: { id: 'user-1', email: 'user@example.com', displayName: '测试用户', role: 'member' } });
      if (path === '/api/auth/register') return Promise.resolve({ token: 'new-token', user: { id: 'user-2', email: 'new@example.com', displayName: '新用户', role: 'member' } });
      if (path === '/api/auth/me') return Promise.resolve({ id: 'user-1', email: 'user@example.com', displayName: '测试用户', role: 'member' });
      if (path === '/api/me/favorites') return Promise.resolve({ items: [] });
      if (path === '/api/me/search-history') return Promise.resolve({ items: [{ id: 'history-1', query: '历史生防', filters: { functionTag: 'biocontrol', temperature: null, ph: 7 }, resultCount: 1, createdAt: '2026-01-01' }] });
      if (path.startsWith('/api/me/favorites/')) return Promise.resolve(undefined);
      if (path === '/api/recommendations/combinations' && options?.method === 'POST') return Promise.resolve({ recordId: 'combination-1', items: [{ members: [{ id: 'species-1', slug: 'bacillus-test', latinName: 'Bacillus test', chineseName: '测试菌', safetyLevel: 'BSL-1', functionTags: ['biocontrol'], evidenceCount: 1 }, { id: 'species-2', slug: 'yeast', latinName: 'Saccharomyces cerevisiae', chineseName: '酿酒酵母', safetyLevel: 'BSL-1', functionTags: ['fermentation'], evidenceCount: 1 }], score: 95, temperatureMin: 25, temperatureMax: 30, phMin: 6, phMax: 6, compatible: true, reasons: ['功能互补'] }], disclaimer: '需要实验验证' });
      if (path === '/api/recommendations/combinations/combination-1/feedback' && options?.method === 'POST') return Promise.resolve({ message: 'ok' });
      if (path === '/api/recommendations' && options?.method === 'POST') {
        if (String(options.body).includes('不存在')) return Promise.resolve({ recordId: 'recommend-empty', parsedIntent: { sourceEnvironment: '不存在' }, items: [], relaxationSuggestions: ['暂无匹配来源环境的菌种，可取消来源限制。'], disclaimer: '仅供科研参考' });
        return Promise.resolve({ recordId: 'recommend-1', parsedIntent: { functionTag: 'biocontrol', temperature: 30, safetyLevel: 'BSL-1' }, items: [{ ...species, score: 92, evidenceCount: 2, evidenceReferences: [{ id: 'evidence-1', title: '生防功能研究', publicationYear: 2026, doi: '10.1000/test', conclusion: '支持生防功能', evidenceLevel: 'high', evidenceScore: 90 }], reasons: ['功能标签匹配'], riskWarning: '' }], disclaimer: '仅供科研参考' });
      }
      return Promise.resolve(undefined);
    });
  });

  it('首页展示公开统计并保留主导航', async () => {
    render(<App />);
    const overview = screen.getByLabelText('知识库数据概览');
    expect(await screen.findByText('1,234')).toBeInTheDocument();
    expect(overview).toHaveTextContent('收录菌种1,234功能分类12文献证据402代谢通路0');
    expect(screen.getAllByRole('button', { name: /智能推荐/ })).toHaveLength(1);
  });

  it('推荐无结果时展示放宽建议', async () => {
    render(<App />);
    fireEvent.click(screen.getByRole('button', { name: '智能推荐' }));
    fireEvent.change(screen.getByPlaceholderText(/寻找适合 30°C/), { target: { value: '寻找不存在环境的菌种' } });
    fireEvent.click(screen.getByRole('button', { name: '生成推荐' }));
    expect(await screen.findByText('暂无匹配来源环境的菌种，可取消来源限制。')).toBeInTheDocument();
  });

  it('生成双功能组合菌建议', async () => {
    vi.spyOn(window, 'prompt').mockReturnValue('培养窗口清晰');
    render(<App />);
    fireEvent.click(screen.getByRole('button', { name: '智能推荐' }));
    await screen.findAllByText('生防', { selector: 'option' });
    fireEvent.change(screen.getByLabelText('第一个目标功能'), { target: { value: 'biocontrol' } });
    fireEvent.change(screen.getByLabelText('第二个目标功能'), { target: { value: 'fermentation' } });
    fireEvent.click(screen.getByRole('button', { name: '生成组合建议' }));
    expect(await screen.findByText('存在共同培养窗口')).toBeInTheDocument();
    expect(screen.getByText('共同温度：25–30 °C · 共同 pH：6–6')).toBeInTheDocument();
    fireEvent.click(screen.getByRole('button', { name: '👍 有帮助' }));
    await waitFor(() => expect(requestMock).toHaveBeenCalledWith('/api/recommendations/combinations/combination-1/feedback', { method: 'POST', body: JSON.stringify({ feedbackType: 'helpful', content: '培养窗口清晰' }) }));
  });

  it('读取已发布首页并在返回页面时更新推荐菌种', async () => {
    const fallback = requestMock.getMockImplementation()!;
    let title = '物种';
    requestMock.mockImplementation((path: string, options?: RequestInit) =>
      path === '/api/site'
        ? Promise.resolve({ ...defaults, title, featured: [species.slug] })
        : fallback(path, options));
    render(<App />);
    expect(await screen.findByText('物种')).toBeInTheDocument();
    expect(await screen.findByText('推荐菌种')).toBeInTheDocument();
    title = '分类';
    fireEvent.focus(window);
    expect(await screen.findByText('分类')).toBeInTheDocument();
  });

  it('文献检索提交关键词，切到缺文献时清除互斥条件', async () => {
    render(<App />);
    await screen.findAllByText('Bacillus test');
    const mode = screen.getByLabelText('文献收录情况');
    const input = screen.getByLabelText('文献关键词');
    fireEvent.change(mode, { target: { value: 'with' } });
    fireEvent.change(input, { target: { value: 'Li 2024' } });
    fireEvent.click(screen.getByRole('button', { name: '搜索' }));
    await screen.findByText(/文献含“Li 2024”/);
    expect(requestMock.mock.calls.some(([path]) => String(path).includes('paperQuery=Li+2024'))).toBe(true);
    fireEvent.change(mode, { target: { value: 'without' } });
    expect(input).toHaveValue('');
    expect(input).toBeDisabled();
  });

  it('组合关键词、功能、温度、pH、安全等级和来源环境进行搜索', async () => {
    render(<App />);
    await screen.findAllByText('Bacillus test');
    fireEvent.change(screen.getByPlaceholderText(/搜索菌种、功能/), { target: { value: '芽孢杆菌' } });
    fireEvent.change(screen.getByLabelText('功能标签'), { target: { value: 'biocontrol' } });
    fireEvent.change(screen.getByLabelText('适宜温度 °C'), { target: { value: '30' } });
    fireEvent.change(screen.getByLabelText('适宜 pH'), { target: { value: '7' } });
    fireEvent.change(screen.getByLabelText('安全等级'), { target: { value: 'BSL-1' } });
    fireEvent.change(screen.getByLabelText('来源环境'), { target: { value: '土壤' } });
    fireEvent.click(screen.getByRole('button', { name: '搜索' }));

    await waitFor(() => {
      const searchPath = requestMock.mock.calls.map(([path]) => String(path)).find((path) => path.includes('q=%E8%8A%BD%E5%AD%A2%E6%9D%86%E8%8F%8C'));
      expect(searchPath).toContain('functionTag=biocontrol');
      expect(searchPath).toContain('temperature=30');
      expect(searchPath).toContain('ph=7');
      expect(searchPath).toContain('safetyLevel=BSL-1');
      expect(searchPath).toContain('sourceEnvironment=%E5%9C%9F%E5%A3%A4');
    });
  });

  it('打开菌种详情后可以关闭并恢复完整列表布局', async () => {
    const { container } = render(<App />);
    const speciesButton = await screen.findByRole('button', { name: /Bacillus test测试芽孢杆菌/ });
    fireEvent.click(speciesButton);
    expect(await screen.findByRole('button', { name: '关闭菌种详情' })).toBeInTheDocument();
    expect(container.querySelector('.contentGrid')).toHaveClass('hasDetail');

    fireEvent.click(screen.getByRole('button', { name: '关闭菌种详情' }));
    expect(screen.queryByRole('button', { name: '关闭菌种详情' })).not.toBeInTheDocument();
    expect(container.querySelector('.contentGrid')).toHaveClass('listOnly');
    expect(window.location.pathname).toBe('/');
  });

  it('提交可解释推荐并发送有用反馈', async () => {
    vi.spyOn(window, 'prompt').mockReturnValue('候选理由清晰');
    const { container } = render(<App />);
    fireEvent.click(screen.getByRole('button', { name: '智能推荐' }));
    await screen.findAllByText('生防', { selector: 'option' });
    fireEvent.change(screen.getByPlaceholderText(/寻找适合 30°C/), { target: { value: '寻找土壤生防菌' } });
    fireEvent.change(container.querySelector('.recommendForm select')!, { target: { value: 'biocontrol' } });
    fireEvent.click(screen.getByRole('button', { name: '生成推荐' }));

    expect(await screen.findByText('功能标签匹配')).toBeInTheDocument();
    expect(screen.getByText('温度：30 °C')).toBeInTheDocument();
    fireEvent.click(screen.getByText('查看推荐证据（1 条）'));
    expect(screen.getByText('生防功能研究')).toBeInTheDocument();
    const recommendCall = requestMock.mock.calls.find(([path, options]) => path === '/api/recommendations' && options?.method === 'POST');
    expect(JSON.parse(String(recommendCall?.[1]?.body))).toEqual(expect.objectContaining({ requirement: '寻找土壤生防菌', functionTag: 'biocontrol', limit: 5 }));
    fireEvent.click(screen.getByRole('button', { name: '👍 有帮助' }));
    await waitFor(() => expect(requestMock).toHaveBeenCalledWith('/api/recommendations/recommend-1/feedback', { method: 'POST', body: JSON.stringify({ feedbackType: 'helpful', content: '候选理由清晰' }) }));
    expect(await screen.findByText('感谢反馈，我们会用于改进推荐质量。')).toBeInTheDocument();
  });

  it('登录后使用收藏和搜索历史', async () => {
    render(<App />); await screen.findAllByText('Bacillus test'); fireEvent.click(screen.getByRole('button', { name: /Bacillus test测试芽孢杆菌/ })); await screen.findByRole('button', { name: '关闭菌种详情' }); fireEvent.click(screen.getByRole('button', { name: '我的资料库' })); fireEvent.change(screen.getByLabelText('用户邮箱'), { target: { value: 'user@example.com' } }); fireEvent.change(screen.getByLabelText('用户密码'), { target: { value: 'password1' } }); fireEvent.click(screen.getByRole('button', { name: '登录' }));
    expect(await screen.findByText('测试用户 的资料库')).toBeInTheDocument(); fireEvent.click(screen.getByRole('button', { name: '收藏当前菌种' })); await waitFor(() => expect(requestMock).toHaveBeenCalledWith('/api/me/favorites/bacillus-test', expect.objectContaining({ method: 'PUT' }))); fireEvent.click(screen.getByRole('button', { name: /历史生防/ })); await waitFor(() => expect(requestMock.mock.calls.some(([path]) => String(path).includes('q=%E5%8E%86%E5%8F%B2%E7%94%9F%E9%98%B2'))).toBe(true)); fireEvent.click(screen.getByRole('button', { name: '我的资料库' })); fireEvent.click(screen.getByRole('button', { name: '清空' })); await waitFor(() => expect(requestMock).toHaveBeenCalledWith('/api/me/search-history', { method: 'DELETE' })); fireEvent.click(screen.getByRole('button', { name: '退出' })); expect(screen.getByText('登录后可跨设备保存候选菌种和检索记录。')).toBeInTheDocument();
  });

  it('注册普通用户', async () => {
    render(<App />); fireEvent.click(screen.getByRole('button', { name: '我的资料库' })); fireEvent.click(screen.getByRole('button', { name: '创建账号' })); fireEvent.change(screen.getByLabelText('显示名称'), { target: { value: '新用户' } }); fireEvent.change(screen.getByLabelText('用户邮箱'), { target: { value: 'new@example.com' } }); fireEvent.change(screen.getByLabelText('用户密码'), { target: { value: 'password1' } }); fireEvent.click(screen.getByRole('button', { name: '注册' })); await waitFor(() => expect(requestMock).toHaveBeenCalledWith('/api/auth/register', expect.objectContaining({ method: 'POST' }))); expect(await screen.findByText('新用户 的资料库')).toBeInTheDocument();
  });
  it('项目访客可以预览笔记，登录后回到项目页', async () => {
    window.history.replaceState({}, '', '/designs');
    const preview = render(<App />);
    expect(screen.getByText('项目示例 · 仅供预览')).toBeInTheDocument();
    const link = screen.getByRole('link', { name: '登录 / 注册' });
    expect(link).toHaveAttribute('href', '/account?from=designs');
    window.history.replaceState({}, '', link.getAttribute('href')!);
    preview.unmount();
    render(<App />);
    expect(screen.getByText('登录后继续整理项目')).toBeInTheDocument();
    fireEvent.change(screen.getByLabelText('用户邮箱'), { target: { value: 'user@example.com' } });
    fireEvent.change(screen.getByLabelText('用户密码'), { target: { value: 'password123' } });
    fireEvent.click(screen.getByRole('button', { name: '登录' }));
    expect(await screen.findByText('新建设计项目')).toBeInTheDocument();
    expect(window.location.pathname).toBe('/designs');
    expect(window.location.search).toBe('');
  });
});
