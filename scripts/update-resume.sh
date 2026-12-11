#!/usr/bin/env bash
#
# Sync the resume from https://github.com/f-moya/resume into this site.
#
#   1. Clone the resume repo into .cache/resume (only if it isn't there yet),
#      otherwise fast-forward it to the latest origin/main.
#   2. Build the PDF with `npm run pdf` in that repo.
#   3. Copy build/resume.pdf  -> public/resume.pdf
#      and   resume.md        -> src/content/pages/resume.md (site frontmatter added)
#   4. Commit the two updated files here (it never pushes).
#
# Usage: scripts/update-resume.sh [--force] [--no-commit]
#   --force      rebuild and commit even if the resume repo has no new commits
#   --no-commit  update the files but leave them uncommitted

set -euo pipefail

REPO_URL="https://github.com/f-moya/resume.git"
BRANCH="main"

SITE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
CLONE_DIR="$SITE_DIR/.cache/resume"
PDF_DEST="public/resume.pdf"
PAGE_DEST="src/content/pages/resume.md"

FORCE=0
COMMIT=1
for arg in "$@"; do
  case "$arg" in
    --force) FORCE=1 ;;
    --no-commit) COMMIT=0 ;;
    -h|--help) sed -n '2,15p' "${BASH_SOURCE[0]}" | sed 's/^# \{0,1\}//'; exit 0 ;;
    *) echo "Unknown option: $arg" >&2; exit 2 ;;
  esac
done

# 1. Clone if missing, otherwise pull the latest main.
if [ ! -d "$CLONE_DIR/.git" ]; then
  echo "Cloning $REPO_URL into .cache/resume ..."
  mkdir -p "$(dirname "$CLONE_DIR")"
  git clone --branch "$BRANCH" "$REPO_URL" "$CLONE_DIR"
else
  echo "Pulling latest $BRANCH in .cache/resume ..."
  git -C "$CLONE_DIR" pull --ff-only origin "$BRANCH"
fi

SOURCE_SHA="$(git -C "$CLONE_DIR" rev-parse HEAD)"
SHORT_SHA="$(git -C "$CLONE_DIR" rev-parse --short HEAD)"

# Skip when this resume commit was already synced (the PDF embeds a timestamp,
# so rebuilding it would otherwise create a new commit on every run).
if [ "$FORCE" -eq 0 ] && git -C "$SITE_DIR" log --grep="Resume-Source: $SOURCE_SHA" --format=%H -n 1 | grep -q .; then
  echo "Already up to date with resume $SHORT_SHA. Use --force to rebuild anyway."
  exit 0
fi

# 2. Build the PDF.
echo "Building PDF for resume $SHORT_SHA ..."
(
  cd "$CLONE_DIR"
  npm ci --no-audit --no-fund
  npm run pdf
)
[ -f "$CLONE_DIR/build/resume.pdf" ] || { echo "build/resume.pdf was not produced" >&2; exit 1; }

# 3. Copy the PDF and regenerate the HTML page from resume.md.
cp "$CLONE_DIR/build/resume.pdf" "$SITE_DIR/$PDF_DEST"

python3 -I - "$CLONE_DIR/resume.md" "$SITE_DIR/$PAGE_DEST" <<'PY'
import re, sys
src, dest = sys.argv[1], sys.argv[2]
text = open(src, encoding="utf-8").read()
body = text.split("\n", 1)[1].lstrip("\n")             # drop the "# Name" heading
body = re.sub(r"<!--.*?-->\n*", "", body, flags=re.S)  # drop HTML comments (TODOs)
frontmatter = (
    "---\n"
    'title: "Resume"\n'
    'description: "Resume of Federico Moyá, staff engineer working on backend and data infrastructure."\n'
    "---\n\n"
    "[Download PDF version](/resume.pdf)\n\n"
)
open(dest, "w", encoding="utf-8").write(frontmatter + body)
PY

echo "Updated $PDF_DEST and $PAGE_DEST"

# 4. Commit.
if [ "$COMMIT" -eq 0 ]; then
  echo "Skipping commit (--no-commit)."
  exit 0
fi

cd "$SITE_DIR"
git add -- "$PDF_DEST" "$PAGE_DEST"
if git diff --cached --quiet -- "$PDF_DEST" "$PAGE_DEST"; then
  echo "No changes to commit."
  exit 0
fi

git commit -m "Update resume to $SHORT_SHA

Rebuild resume.pdf and regenerate the resume page from f-moya/resume.

Resume-Source: $SOURCE_SHA" -- "$PDF_DEST" "$PAGE_DEST"
echo "Committed. Push when ready: git push"
