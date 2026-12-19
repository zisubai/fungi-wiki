import { useEffect, useRef, useState } from 'react';
import { request } from '../../api';
import { extractDOI } from './Citation';
import { readPDF } from './pdf';

export type Paper = { doi: string; title?: string; authors?: string; journal?: string; publicationYear?: number | null; excerpt?: string };
type Entry = Paper & { key: string; error?: string; name?: string };

export function ImportPapers({ onPick, disabled }: { onPick: (paper: Paper) => void; disabled: boolean }) {
  const [text, setText] = useState('');
  const [queue, setQueue] = useState<Entry[]>([]);
  const [message, setMessage] = useState('');
  const [busy, setBusy] = useState(false);
  const active = useRef<AbortController | null>(null);
  useEffect(() => () => active.current?.abort(), []);

  async function load(files: File[] = []) {
    const ids = files.length ? [] : text.split(/[,，\s]+/).filter(Boolean);
    if (ids.length + files.length > 30) { setMessage('每批最多 30 条，请分批导入。'); return; }
    const seen = new Set(queue.map(row => row.key));
    const controller = new AbortController();
    active.current = controller;
    setBusy(true);
    let skipped = 0;
    const errors: string[] = [];
    for (const value of [...files, ...ids]) {
      if (controller.signal.aborted) break;
      const name = typeof value === 'string' ? '' : value.name;
      setMessage('正在读取 ' + (name || value));
      try {
        const paper = typeof value === 'string' ? { doi: extractDOI(value), excerpt: '' } : await readPDF(value);
        if (!paper.doi && !name) throw new Error('DOI 格式有误');
        const key = paper.doi || name;
        if (seen.has(key)) { skipped++; continue; }
        seen.add(key);
        const entry: Entry = { ...paper, name, key };
        if (paper.doi && !name) {
          try {
            const data = await request<Paper>('/api/admin/literature/lookup?doi=' + encodeURIComponent(paper.doi), { signal: controller.signal });
            if (data.doi !== paper.doi) throw new Error();
            Object.assign(entry, data);
          } catch { entry.error = '未查到书目，填入时重试'; }
        }
        if (!controller.signal.aborted) setQueue(rows => [...rows, entry]);
      } catch (e) {
        errors.push((name || value) + ' · ' + (e instanceof Error ? e.message : '读取失败'));
      }
    }
    setBusy(false);
    setMessage([controller.signal.aborted ? '已停止' : '读取完成', '跳过重复 ' + skipped + ' 条', ...errors].join(' · '));
  }

  return <details className="paperImport">
    <summary>PDF 与批量 DOI 导入 · 暂存 {queue.length} 条</summary>
    <p>每批最多 30 条。PDF 仅在本机读取前两页，填入表单后请核对 DOI 和摘要。离开本页将清空暂存。</p>
    <input type="file" multiple accept="application/pdf,.pdf" aria-label="选择论文 PDF" disabled={busy}
      onChange={e => { const files = Array.from(e.target.files || []); e.target.value = ''; if (files.length) void load(files); }} />
    <textarea aria-label="批量 DOI" rows={3} placeholder="每行一个 DOI 或 doi.org 链接" value={text} onChange={e => setText(e.target.value)} />
    <button disabled={busy || !text.trim()} onClick={() => void load()}>批量读取书目</button>
    {busy && <button onClick={() => active.current?.abort()}>停止</button>}
    <p role="status">{message}</p>
    {queue.map(x => <article key={x.key}>
      <span>{x.title || x.name || x.doi}<small>{[x.doi || '未识别 DOI', x.error, x.excerpt && '含摘要'].filter(Boolean).join(' · ')}</small></span>
      <button disabled={disabled} onClick={() => onPick(x)}>填入表单</button>
      <button disabled={busy} onClick={() => setQueue(rows => rows.filter(row => row.key !== x.key))}>移除</button>
    </article>)}
  </details>;
}
