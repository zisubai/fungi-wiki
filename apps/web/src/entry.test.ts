import { afterEach, expect, it } from 'vitest';
import { prepareEntry } from './entry';

afterEach(() => {
  history.replaceState(null, '', '/');
  document.documentElement.scrollTop = 0;
});

it.each(['/', '/recommend'])('starts a direct visit to %s at the top of the homepage', path => {
  history.replaceState(null, '', path);
  const length = history.length;
  document.documentElement.scrollTop = 640;
  prepareEntry('navigate', '');
  expect(location.pathname).toBe('/');
  expect(history.length).toBe(length);
  expect(document.documentElement.scrollTop).toBe(0);
});

it.each(['reload', 'back_forward'] as const)('preserves recommendations on %s', type => {
  history.replaceState(null, '', '/recommend');
  prepareEntry(type, '');
  expect(location.pathname).toBe('/recommend');
});

it.each(['/account', '/species/example', '/recommend?q=example', '/#catalog'])('preserves deep link %s', path => {
  history.replaceState(null, '', path);
  prepareEntry('navigate', '');
  expect(location.pathname + location.search + location.hash).toBe(path);
});

it('keeps an explicitly linked recommendation page', () => {
  history.replaceState(null, '', '/recommend');
  prepareEntry('navigate', 'https://example.com/');
  expect(location.pathname).toBe('/recommend');
});
