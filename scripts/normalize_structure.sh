#!/usr/bin/env bash
# Safe normalization script for Unix-like systems. Non-destructive: copies files and reports actions.
set -euo pipefail
ROOT="$(pwd)"
echo "Repository root: $ROOT"

# Rename 'all projects' -> 'all-projects' (copy contents)
if [ -d "$ROOT/all projects" ]; then
  if [ ! -d "$ROOT/all-projects" ]; then
    echo "Copying 'all projects' to 'all-projects'..."
    mkdir -p "$ROOT/all-projects"
    cp -a "$ROOT/all projects/". "$ROOT/all-projects/"
    echo "Copied. Original remains at 'all projects'"
  else
    echo "'all-projects' already exists; skipping copy."
  fi
else
  echo "No 'all projects' folder found; skipping."
fi

# Consolidate images: copy from image/ to images/ without overwriting
if [ -d "$ROOT/image" ] && [ -d "$ROOT/images" ]; then
  echo "Consolidating images from 'image' to 'images' (no overwrite)..."
  for f in "$ROOT/image"/*; do
    [ -f "$f" ] || continue
    name=$(basename "$f")
    if [ ! -f "$ROOT/images/$name" ]; then
      cp "$f" "$ROOT/images/$name"
      echo "Copied $name"
    else
      echo "Exists $name — skipping"
    fi
  done
else
  echo "One or both image folders missing; skipping image consolidation."
fi

echo "Normalization script finished. Review copied files and remove originals manually when ready."