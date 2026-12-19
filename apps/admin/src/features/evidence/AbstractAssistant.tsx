import { useEffect, useRef, useState } from 'react';
import { request } from '../../api';

type Props = {
  excerpt: string;
  current: string;
  disabled: boolean;
  onApply: (text: string) => void;
};

export function AbstractAssistant({ excerpt, current, disabled, onApply }: Props) {
  const [source, setSource] = useState(excerpt);
  const [preview, setPreview] = useState('');
  const [message, setMessage] = useState('');
  const [busy, setBusy] = useState(false);
  const active = useRef<AbortController | null>(null);
  useEffect(() => () => active.current?.abort(), []);

  async function generate(mode: 'translate' | 'summarize') {
    if (busy || !source.trim()) return;
    const controller = new AbortController();
    active.current = controller;
    setBusy(true);
    setMessage('正在处理…');
    setPreview('');
    try {
      const data = await request<{ text: string }>('/api/admin/literature/abstract', {
        method: 'POST', signal: controller.signal,
        body: JSON.stringify({ mode, text: source.trim() }),
      });
      if (controller.signal.aborted) return;
      setPreview(data.text);
      setMessage('请对照原文核对术语、数字和结论。');
    } catch (e) {
      if (!controller.signal.aborted) setMessage(e instanceof Error ? e.message : '处理失败，请重试');
    } finally {
      if (!controller.signal.aborted) setBusy(false);
    }
  }

  return <details className="abstractAssistant" open={!!excerpt}>
    <summary>英文翻译与中文摘要生成</summary>
    <p>点击处理后，仅将下方文字发给配置的模型服务。请勿输入保密内容。</p>
    <label><span>文献原文</span>
      <textarea rows={5} maxLength={6000} placeholder="粘贴论文摘要或需要概括的段落" disabled={busy || disabled}
        value={source} onChange={e => { setSource(e.target.value); setPreview(''); setMessage(''); }} />
    </label>
    <div className="actions">
      <button type="button" disabled={disabled || busy || !source.trim()} onClick={() => generate('translate')}>翻译英文摘要</button>
      <button type="button" disabled={disabled || busy || !source.trim()} onClick={() => generate('summarize')}>生成中文摘要</button>
      {busy && <button type="button" onClick={() => { active.current?.abort(); setBusy(false); setMessage('已取消'); }}>取消</button>}
    </div>
    {message && <p role="status">{message}</p>}
    {preview && <>
      <label><span>模型草稿</span><textarea rows={6} maxLength={4000} value={preview} onChange={e => setPreview(e.target.value)} /></label>
      <button type="button" disabled={disabled || !preview.trim()} onClick={() => {
        if (current.trim() && !window.confirm('用模型草稿替换已填写的中文摘要？')) return;
        onApply(preview.trim());
        setPreview('');
        setMessage('已填入中文摘要，仍需提交审核。');
      }}>采用草稿</button>
    </>}
  </details>;
}
