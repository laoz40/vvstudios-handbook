#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
REF_DIR="$ROOT_DIR/.ref/vvstudios"
REPO_URL="https://github.com/laoz40/vvstudios.git"
BRANCH="${1:-production}"

# Cone mode automatically includes root files (GLOSSARY.md, AGENTS.md, etc.)
SPARSE_PATHS=(
  "src/domain/booking"
  "src/domain/revisions"
  "src/sites/studio/features/editor"
  "src/sites/studio/features/handbook"
  "src/sites/studio/features/sessions"
)

if [ -d "$REF_DIR/.git" ]; then
  echo "Updating reference repo ($BRANCH)..."
  git -C "$REF_DIR" sparse-checkout set "${SPARSE_PATHS[@]}"
  git -C "$REF_DIR" fetch --depth 1 origin "$BRANCH"
  git -C "$REF_DIR" checkout -B "$BRANCH" FETCH_HEAD
else
  echo "Cloning sparse reference repo ($BRANCH)..."
  mkdir -p "$(dirname "$REF_DIR")"
  git clone --depth 1 --filter=blob:none --sparse --branch "$BRANCH" "$REPO_URL" "$REF_DIR"
  git -C "$REF_DIR" sparse-checkout set "${SPARSE_PATHS[@]}"
fi

echo "Reference ready at $REF_DIR (branch: $BRANCH)"
