import { act, renderHook } from '@testing-library/react';
import { expect, it, vi } from 'vitest';
import { useLatestRequest } from './useLatestRequest';

it('ignores late results after changing filters', async () => {
  const apply = vi.fn();
  const error = vi.fn();
  const { result } = renderHook(() => useLatestRequest(error));
  let finish!: (value: string) => void;
  let signal!: AbortSignal;
  act(() => {
    void result.current.run(s => {
      signal = s;
      return new Promise<string>(resolve => { finish = resolve; });
    }, apply);
  });
  expect(result.current.loading).toBe(true);
  act(() => result.current.cancel());
  expect(signal.aborted).toBe(true);
  expect(result.current.loading).toBe(false);
  await act(() => result.current.run(async () => 'new', apply));
  await act(async () => { finish('old'); });
  expect(apply.mock.calls).toEqual([['new']]);
});

it('unlocks a stalled request and allows retry', async () => {
  vi.useFakeTimers();
  try {
    const error = vi.fn();
    const apply = vi.fn();
    const { result } = renderHook(() => useLatestRequest(error));
    act(() => { void result.current.run(() => new Promise(() => {}), apply); });
    act(() => { vi.advanceTimersByTime(29_999); });
    expect(result.current.loading).toBe(true);
    act(() => { vi.advanceTimersByTime(1); });
    expect(result.current.loading).toBe(false);
    expect(error).toHaveBeenLastCalledWith(expect.stringContaining('超时'));
    await act(() => result.current.run(async () => 'retry', apply));
    expect(apply).toHaveBeenCalledWith('retry');
  } finally {
    vi.useRealTimers();
  }
});
