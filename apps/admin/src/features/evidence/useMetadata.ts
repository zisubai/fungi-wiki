import { useEffect, useState } from 'react';
import { request } from '../../api';

export type Metadata = { title: string; authors: string; journal: string; publicationYear: string };
type Response = Omit<Metadata, 'publicationYear'> & { doi: string; publicationYear: number | null };
type Lookup = { doi: string; data?: Metadata; error?: string };

export function useMetadata(doi: string) {
  const [result, setResult] = useState<Lookup>();
  const [attempt, setAttempt] = useState(0);
  useEffect(() => {
    setResult(undefined);
    if (!doi) return;
    const controller = new AbortController();
    const timer = window.setTimeout(async () => {
      try {
        const data = await request<Response>('/api/admin/literature/lookup?doi=' + encodeURIComponent(doi), { signal: controller.signal });
        if (controller.signal.aborted) return;
        if (data.doi !== doi) throw new Error('返回的 DOI 不一致，请手动核对');
        const { title, authors, journal, publicationYear } = data;
        setResult({ doi, data: { title, authors, journal, publicationYear: String(publicationYear ?? '') } });
      } catch (e) {
        if (!controller.signal.aborted) setResult({ doi, error: e instanceof Error ? e.message : '查询失败，可手动填写' });
      }
    }, 650);
    return () => { window.clearTimeout(timer); controller.abort(); };
  }, [doi, attempt]);
  return { result: result?.doi === doi ? result : undefined, retry: () => setAttempt(n => n + 1) };
}
