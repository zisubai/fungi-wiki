import { fireEvent, render, screen } from '@testing-library/react';
import { expect, it, vi } from 'vitest';
import { AbstractAssistant } from './AbstractAssistant';
import { request } from '../../api';

vi.mock('../../api', () => ({ request: vi.fn() }));

it('仅在点击后发送原文，拒绝覆盖和确认采用分开处理', async () => {
  const apply = vi.fn();
  vi.mocked(request).mockResolvedValueOnce({ text: '中文草稿' });
  render(<AbstractAssistant current="已有" excerpt="Sample" disabled={false} onApply={apply} />);
  expect(request).not.toHaveBeenCalled();
  fireEvent.click(screen.getByText('翻译英文摘要'));
  expect(request).toHaveBeenCalledWith('/api/admin/literature/abstract', expect.objectContaining({ body: JSON.stringify({mode:'translate',text:'Sample'}) }));
  const draft = await screen.findByLabelText('模型草稿');
  fireEvent.change(draft, {target:{value:'校正内容'}});
  const confirm = vi.spyOn(window, 'confirm').mockReturnValueOnce(false).mockReturnValueOnce(true);
  try {
    fireEvent.click(screen.getByText('采用草稿'));
    expect(apply).not.toHaveBeenCalled();
    fireEvent.click(screen.getByText('采用草稿'));
    expect(apply).toHaveBeenCalledWith('校正内容');
  } finally { confirm.mockRestore(); }
});

it('生成失败可重试，取消后不再显示迟到的草稿', async () => {
  let done!: (v: unknown) => void;
  vi.mocked(request).mockRejectedValueOnce(new Error('暂不可用')).mockImplementationOnce(() => new Promise(resolve => {done=resolve;}));
  render(<AbstractAssistant current="" excerpt="" disabled={false} onApply={vi.fn()} />);
  fireEvent.click(screen.getByText('英文翻译与中文摘要生成'));
  fireEvent.change(screen.getByLabelText('文献原文'), {target:{value:'Sample'}});
  fireEvent.click(screen.getByText('生成中文摘要'));
  expect(await screen.findByText('暂不可用')).toBeVisible();
  fireEvent.click(screen.getByText('生成中文摘要'));
  fireEvent.click(screen.getByText('取消'));
  done({text:'迟到的内容'});
  expect(await screen.findByText('已取消')).toBeVisible();
  expect(screen.queryByLabelText('模型草稿')).toBeNull();
});
