// @ts-check
import { defineConfig } from 'astro/config';

// https://astro.build/config
export default defineConfig({
  // Astro 7 changed the default to 'jsx', which removes the whitespace around elements at line breaks
  // (words next to links join). `true` keeps the lossless compression that Astro 6 used.
  compressHTML: true,
  site: 'https://cv.igorp.com',
  base: '/',
  output: 'static',
  build: {
    assets: '_assets',
  },
});
