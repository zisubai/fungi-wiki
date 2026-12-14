import { afterEach, expect, it } from 'vitest';
import { prepareEntry } from './entry';

afterEach(() => {
  window.dispatchEvent(new Event('pageshow'));
  history.replaceState(null, '', '/');
  document.documentElement.scrollTop = 0;
});

it.each(['/', '/recommend', '/account', '/topics', '/designs', '/pathways'])('starts a direct visit to %s at the top of the homepage', path => {
  history.replaceState(null, '', path);
  const length = history.length;
  document.documentElement.scrollTop = 640;
  prepareEntry('navigate', '');
  expect(location.pathname).toBe('/');
  expect(history.length).toBe(length);
  expect(document.documentElement.scrollTop).toBe(0);
});

it.each(['/', '/recommend'])('opens the homepage at the top on reload of %s', path => {
  history.replaceState(null, '', path);
  document.documentElement.scrollTop = 640;
  prepareEntry('reload', location.href);
  expect(location.pathname).toBe('/');
  expect(document.documentElement.scrollTop).toBe(0);
  expect(history.scrollRestoration).toBe('manual');
  window.dispatchEvent(new Event('pageshow'));
  expect(history.scrollRestoration).toBe('auto');
});

it('preserves recommendations during history navigation', () => {
  history.replaceState(null, '', '/recommend');
  prepareEntry('back_forward', '');
  expect(location.pathname).toBe('/recommend');
});

it.each(['/account?from=designs', '/species/example', '/recommend?q=example', '/#catalog'])('preserves deep link %s', path => {
  history.replaceState(null, '', path);
  prepareEntry('navigate', '');
  expect(location.pathname + location.search + location.hash).toBe(path);
});

it('opens the homepage from an external section link', () => {
  history.replaceState(null, '', '/recommend');
  prepareEntry('navigate', 'https://example.com/');
  expect(location.pathname).toBe('/');
});

it('keeps internal links to the pathway library working', () => {
  history.replaceState(null, '', '/pathways');
  prepareEntry('navigate', location.origin + '/species/example');
  expect(location.pathname).toBe('/pathways');
});
