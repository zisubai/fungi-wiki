type CitationFields = {
  title: string; authors: string; journal: string; publicationYear: string | number | null;
  doi: string; pmid: string; sourceUrl: string; isTaxonomy?: boolean;
};

export function extractDOI(value: string) {
  let text = value.trim().replace(/^doi:\s*/i, '');
  if (/^https?:\/\/(dx\.)?doi\.org\//i.test(text)) {
    try { text = decodeURIComponent(new URL(text).pathname.slice(1)); } catch { return ''; }
  }
  return /^10\.\d{4,9}\/[^\s]+$/.test(text) ? text.toLowerCase() : '';
}

export function Completeness({ item }: { item: CitationFields }) {
  const taxonomy = item.isTaxonomy || item.journal?.trim().toLowerCase() === 'ncbi taxonomy'
    || /^https?:\/\/(www\.)?ncbi\.nlm\.nih\.gov\/taxonomy([/?#]|$)/i.test(item.sourceUrl?.trim());
  const fields: Record<string, unknown> = {
    标题: item.title?.trim(),
    来源: extractDOI(item.doi || '') || /^\d+$/.test(item.pmid) || /^https?:\/\/\S+$/i.test(item.sourceUrl?.trim()),
  };
  if (!taxonomy) Object.assign(fields, { 作者: item.authors?.trim(), 期刊: item.journal?.trim(), 年份: item.publicationYear });
  const missing = Object.keys(fields).filter(key => !fields[key]);
  const total = Object.keys(fields).length;
  return <div className="citationProgress">
    <progress max={total} value={total - missing.length} aria-label="书目信息完整度" />
    <span>书目信息 {total - missing.length}/{total}{missing.length ? ' · 缺少' + missing.join('、') : ' · 已填齐'}</span>
  </div>;
}
