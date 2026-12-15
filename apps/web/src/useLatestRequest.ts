import { useEffect, useRef, useState } from 'react';

export function useLatestRequest(showError: (message: string) => void) {
  const [loading, setLoading] = useState(false);
  const current = useRef<AbortController | null>(null);

  useEffect(() => () => {
    current.current?.abort();
  }, []);

  function cancel() {
    current.current?.abort();
    current.current = null;
    setLoading(false);
  }

  async function run<T>(fetchData: (signal: AbortSignal) => Promise<T>, apply: (data: T) => void) {
    current.current?.abort();
    const controller = new AbortController();
    current.current = controller;
    setLoading(true);
    showError('');
    const timer = window.setTimeout(() => {
      cancel();
      showError('请求超时，请重试或更换筛选条件。');
    }, 30_000);
    controller.signal.onabort = () => window.clearTimeout(timer);
    try {
      const data = await fetchData(controller.signal);
      if (!controller.signal.aborted) apply(data);
    } catch (error) {
      if (!controller.signal.aborted) showError(error instanceof Error ? error.message : '请求失败，请重试。');
    } finally {
      window.clearTimeout(timer);
      if (current.current === controller) {
        current.current = null;
        setLoading(false);
      }
    }
  }

  return { loading, run, cancel };
}
