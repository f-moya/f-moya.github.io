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

## Resume

The site shows the resume in two forms, both generated from the private [`f-moya/resume`](https://github.com/f-moya/resume) repo:

- `/resume/` is an HTML page rendered from `src/content/pages/resume.md`.
- `/resume.pdf` is the PDF, served from `public/resume.pdf`.

Both files are generated copies. Don't edit them by hand; change the resume in its own repo and refresh them with:

```bash
scripts/update-resume.sh              # sync, rebuild and commit
scripts/update-resume.sh --no-commit  # update the files but leave them uncommitted
scripts/update-resume.sh --force      # rebuild even if the resume has no new commits
```

The script:

1. Clones `f-moya/resume` into `.cache/resume` (gitignored) if it isn't there, otherwise fast-forwards it to the latest `main`.
2. Runs `npm run pdf` in that clone to build the PDF.
3. Copies the PDF to `public/resume.pdf` and regenerates `src/content/pages/resume.md` from the resume's `resume.md` (site frontmatter added, title and HTML comments removed).
4. Commits those two files. It never pushes, so review the commit and push it yourself.

Notes:

- It skips the rebuild if that resume commit was already synced (tracked by the `Resume-Source:` line in the commit message), because each PDF build embeds a timestamp and would otherwise create a commit on every run.
- The resume repo is private, so this runs locally with your git credentials. It is not part of the CI deploy.
- Requires Node, npm and Python 3.
