import { expect, it } from 'vitest';
import { incomingReading, parseNotes, projectLink, saveNotes } from './legacyReading';

it('保留旧笔记和每篇资料的阅读进度', () => {
  const notes = '第一行\n第二行';
  const readings = [
    {title:'论文 (2026)',href:'/species/demo#paper-abc',done:true},
    {title:'通路',href:'/pathways?q=abc',done:false}
  ];
  expect(parseNotes(saveNotes(notes, readings))).toEqual({notes, readings});
  expect(parseNotes(notes)).toEqual({notes, readings:[]});
});

it('保留文献锚点并拒绝站外链接', () => {
  window.history.replaceState({}, '', projectLink('A & B', '/species/demo#paper-123'));
  expect(incomingReading()?.href).toBe('/species/demo#paper-123');
  window.history.replaceState({}, '', projectLink('A', '//external.test'));
  expect(incomingReading()).toBeNull();
  window.history.replaceState({}, '', '/');
});
