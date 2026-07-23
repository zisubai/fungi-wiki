import { useEffect, useMemo, useState } from 'react';
import type { ReactNode } from 'react';

export function PageHeader({ title, description, action }: { title: string; description: string; action?: ReactNode }) {
  return <header className="header"><div><p className="eyebrow">Admin Console</p><h2>{title}</h2><p>{description}</p></div>{action}</header>;
}

export function Messages({ error, notice }: { error: string; notice: string }) {
  return <>{error && <div className="message error">{error}</div>}{notice && <div className="message success">{notice}</div>}</>;
}

export function usePagination<T>(items: T[], pageSize = 10) {
  const [page, setPage] = useState(1);
  const pageCount = Math.max(1, Math.ceil(items.length / pageSize));
  useEffect(() => { if (page > pageCount) setPage(pageCount); }, [page, pageCount]);
  const pageItems = useMemo(() => items.slice((page - 1) * pageSize, page * pageSize), [items, page, pageSize]);
  return { page, pageCount, pageItems, total: items.length, onPage: setPage, setPage, resetPage: () => setPage(1) };
}

export function Pagination({ page, pageCount, total, onPage }: { page: number; pageCount: number; total: number; onPage: (page: number) => void }) {
  if (pageCount <= 1) return null;
  return <nav className="pagination"><button disabled={page <= 1} onClick={() => onPage(page - 1)}>上一页</button><span>第 {page} / {pageCount} 页 · 共 {total} 条</span><button disabled={page >= pageCount} onClick={() => onPage(page + 1)}>下一页</button></nav>;
}
