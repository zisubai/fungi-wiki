import { defineConfig } from 'vite';

export default defineConfig({
  build: {
    // iOS 16.3 WebViews ignore range syntax such as (width <= 960px).
    cssTarget: ['safari15', 'chrome100', 'firefox100'],
  },
  plugins: [{
    name: 'check-mobile-media-queries',
    enforce: 'post',
    apply: 'build',
    generateBundle(_, bundle) {
      for (const file of Object.values(bundle)) {
        if (file.type !== 'asset' || !file.fileName.endsWith('.css')) continue;
        const css = typeof file.source === 'string' ? file.source : new TextDecoder().decode(file.source);
        const unsupported = css.match(/@media[^{]*[<>][^{]*\{/i);
        if (unsupported) this.error(`${file.fileName}: mobile Safari cannot parse ${unsupported[0]}`);
      }
    },
  }],
});
