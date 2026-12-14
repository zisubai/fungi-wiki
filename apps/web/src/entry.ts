// Only run before the first render. In-app navigation uses pushState.
export function prepareEntry(type: NavigationTimingType | undefined, referrer: string) {
  if (type !== 'navigate' || window.location.hash) return;

  const { pathname, search } = window.location;
  if (pathname === '/recommend' && !search && !referrer) {
    window.history.replaceState(null, '', '/');
  }
  if (window.location.pathname === '/') {
    document.documentElement.scrollTop = 0;
  }
}
