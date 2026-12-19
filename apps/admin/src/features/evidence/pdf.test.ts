import { expect, it } from 'vitest';
import { readHeader, readPDF } from './pdf';

it('识别中英文摘要并排除参考文献中的 DOI', () => {
  expect(readHeader('摘 要：这是 ⼀ 段 ⽰ 例 ⽂ 字。关键词')).toEqual({ doi:'', excerpt:'这是一段示例文字。' });
  expect(readHeader('DOI 10.1234/ABC. 摘 要：示例文本 关键词 测试')).toEqual({ doi:'10.1234/abc', excerpt:'示例文本' });
  expect(readHeader('Abstract A sample. Introduction Text References 10.1234/example')).toEqual({ doi:'', excerpt:'A sample.' });
});

it('过大文件在解析前拒绝', async () => {
  await expect(readPDF({size: 30000000} as File)).rejects.toThrow('25 MB');
});
