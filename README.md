# personal-cv-web

[![Astro](https://img.shields.io/badge/astro-7.x-purple.svg)](https://astro.build)
[![License: MIT](https://img.shields.io/badge/license-MIT-green.svg)](./LICENSE)

**Personal website — Astro static site.**

## Overview

`personal-cv-web` is a statically-generated personal website built with [Astro](https://astro.build). Personal CV / landing page of Igor Pankin.

## Quick Start

Node.js 22.23.4 or later is necessary (Astro 7; see `engines` in `package.json`).

```bash
npm install
npm run dev      # Starts local dev server at localhost:4321
npm run build    # Build production site to ./dist/
npm run preview  # Preview production build locally
```

## Hosting

- Published with **GitHub Pages** at <https://cv.igorp.com>: a push to `main` builds the site with GitHub Actions and deploys it.
- The site is plain static HTML, so it can also be mirrored on a local server as a backup.

## Analytics

- **Cloudflare Web Analytics** only: cookieless page-view statistics, no consent banner needed. The beacon is in
  `src/layouts/BaseLayout.astro` (site `cv.igorp.com`, Cloudflare dashboard -> Web Analytics). The DNS record of
  `cv.igorp.com` is DNS-only (GitHub Pages), so Cloudflare cannot inject the beacon automatically.
- Search traffic: Google Search Console domain property `igorp.com`.
- No Google Analytics and no session recordings on this site.
- robots.txt and a static sitemap.xml are in `public/`; the sitemap is submitted in Google Search Console (domain property `igorp.com`).

## Learn More

- [Astro Documentation](https://docs.astro.build)
