#!/bin/bash
# ─────────────────────────────────────────────────────────────
#  Luis Floria Portfolio — GitHub Setup + Local Preview
#  Run this once from inside the project folder:
#    cd /path/to/this/folder && bash setup-github.sh
# ─────────────────────────────────────────────────────────────

set -e

REPO_NAME="luis-floria-portfolio"
GITHUB_USER="your-github-username"   # ← replace with your GitHub username

echo ""
echo "▸ Initializing git..."
git init
git add .
git commit -m "feat: Luis Floria portfolio — cinematic 3D personal brand site"

echo ""
echo "▸ Creating GitHub repo..."
# Requires GitHub CLI: https://cli.github.com
if command -v gh &> /dev/null; then
  gh repo create "$REPO_NAME" --public --source=. --remote=origin --push
  echo "✓ Repo created and pushed: https://github.com/$GITHUB_USER/$REPO_NAME"
else
  echo "GitHub CLI (gh) not found."
  echo ""
  echo "Option A — Install gh CLI:"
  echo "  brew install gh   # macOS"
  echo "  then run: gh auth login"
  echo "  then re-run this script"
  echo ""
  echo "Option B — Manual:"
  echo "  1. Create a new repo at https://github.com/new"
  echo "     Name: $REPO_NAME  |  Visibility: Public  |  No README"
  echo "  2. Run:"
  echo "     git remote add origin https://github.com/$GITHUB_USER/$REPO_NAME.git"
  echo "     git branch -M main"
  echo "     git push -u origin main"
fi

echo ""
echo "────────────────────────────────────"
echo "  LOCAL PREVIEW"
echo "────────────────────────────────────"
echo "Open the site locally (pick one):"
echo ""
echo "  Python:  python3 -m http.server 3000"
echo "  Node:    npx serve . -p 3000"
echo "  VSCode:  Live Server extension → right-click index.html"
echo ""
echo "Then open: http://localhost:3000"
echo ""
echo "────────────────────────────────────"
echo "  VERCEL DEPLOY"
echo "────────────────────────────────────"
echo "  npx vercel --prod"
echo "  or connect repo at vercel.com/new"
echo ""
