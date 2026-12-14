export type Reading = { title: string; href: string; done: boolean };

export function projectLink(title: string, href: string) {
  return '/designs?' + new URLSearchParams({ title, href });
}

function validLink(href: string) {
  return /^\/(?:species\/[\w%.-]+(?:#paper-[\w-]+)?|pathways\?q=[^\s()]+)$/.test(href);
}

export function incomingReading(): Reading | null {
  const params = new URLSearchParams(window.location.search);
  const title = params.get('title')?.trim();
  const href = params.get('href');
  return title && href && validLink(href) ? { title, href, done: false } : null;
}

// Keep saved references readable in older clients that only show plain notes.
export function parseNotes(notes: string) {
  const readings: Reading[] = [];
  const lines = notes.split('\n');
  while (lines.length) {
    const match = /^- \[([ x])\] \[(.+)\]\((.+)\)$/.exec(lines[lines.length - 1]);
    if (!match || !validLink(match[3])) break;
    readings.unshift({ title: match[2], href: match[3], done: match[1] === 'x' });
    lines.pop();
  }
  return { readings, notes: readings.length ? lines.join('\n').trimEnd() : notes };
}

export function saveNotes(notes: string, readings: Reading[]) {
  return [notes, ...readings.map(item =>
    '- [' + (item.done ? 'x' : ' ') + '] [' + item.title.replace(/[\r\n]+/g, ' ') + '](' + item.href + ')'
  )].filter(Boolean).join('\n');
}
