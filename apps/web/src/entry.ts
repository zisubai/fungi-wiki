const sectionPaths = new Set(['/recommend', '/topics', '/account', '/designs', '/pathways']);

export function prepareEntry(type: NavigationTimingType | undefined, referrer: string) {
  const { pathname, search, hash, origin } = window.location;
  if (type === 'back_forward' || hash) return;

  if (pathname !== '/') {
    if (search || !sectionPaths.has(pathname)) return;
    // Some internal links open a new document instead of using pushState.
    if (type !== 'reload' && referrer.startsWith(origin + '/')) return;
    window.history.replaceState(null, '', '/');
  }

  // Prevent the browser from restoring an old scroll offset after rendering.
  window.history.scrollRestoration = 'manual';
  document.documentElement.scrollTop = 0;
  window.addEventListener('pageshow', () => {
    window.history.scrollRestoration = 'auto';
  }, { once: true });
}
