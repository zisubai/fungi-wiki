import { extractDOI } from './Citation';

export function readHeader(text: string) {
  const normalized = text.replace(/[\u2f00-\u2fd5]/g, c => c.normalize('NFKC'))
    .replace(/([一-龥])\s+(?=[一-龥])/g, '$1').replace(/\s+/g, ' ').trim();
  const header = normalized.split(/\bReferences\b|参考文献/i)[0];
  const raw = header.match(/10\.\d{4,9}\/[-._;()/:a-z0-9]+/i)?.[0] || '';
  const doi = extractDOI(raw.replace(/[.;]+$/, ''));
  const match = header.match(/(?:摘\s*要|\bAbstract\b)\s*[:：.—-]?\s*(.+?)(?=关\s*键\s*词|\bkey\s*words?\b|\bIntroduction\b|引言|前言|$)/i);
  return { doi, excerpt: match?.[1].slice(0, 4000).trim() || '' };
}

export async function readPDF(file: File) {
  if (file.size > 25 * 1024 * 1024) throw new Error('请选择 25 MB 以内的 PDF');
  const pdf = await import('pdfjs-dist');
  pdf.GlobalWorkerOptions.workerSrc = (await import('pdfjs-dist/build/pdf.worker.min.mjs?url')).default;
  const task = pdf.getDocument({ data: await file.arrayBuffer(), isEvalSupported: false });
  try {
    const doc = await task.promise;
    let text = '';
    for (let i = 1; i <= Math.min(doc.numPages, 2); i++) {
      const page = await doc.getPage(i);
      const content = await page.getTextContent();
      text += content.items.map(x => 'str' in x ? x.str : '').join(' ') + ' ';
      page.cleanup();
    }
    if (!text.trim()) throw new Error('未读到文字，扫描件请手动录入');
    return readHeader(text);
  } finally { await task.destroy(); }
}
