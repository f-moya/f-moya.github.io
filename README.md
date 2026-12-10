# fmoya.dev

Personal blog and portfolio, built with [Astro](https://astro.build) and the [AstroPaper](https://github.com/satnaing/astro-paper) theme.

## Development

```bash
npm install --legacy-peer-deps
npm run dev      # http://localhost:4321
npm run build    # type-check, build, and index search into dist/
```

- Posts live in `src/content/posts/`, pages in `src/content/pages/`.
- Site settings (title, socials, features) are in `astro-paper.config.ts`.
- Deployed to GitHub Pages by `.github/workflows/pages-deploy.yml` on push to `main`.
