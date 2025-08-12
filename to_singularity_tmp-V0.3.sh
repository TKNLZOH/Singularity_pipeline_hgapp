#!/bin/bash

FRONTEND_SRC="/srv/hgapp/app/frontend"
BACKEND_SRC="/srv/hgapp/app/backend"
PIPELINE_SRC="/mnt/repository/pipeline"
# ECOSYSTEM_SRC="/srv/hgapp/ecosystem.config.js"

DEST="./singularity_tmp"
IGNORE_FILE=".singularityignore"

if [[ ! -f "$IGNORE_FILE" ]]; then
  echo ".singularityignore not found!"
  exit 1
fi

echo "Cleaning previous data..."
rm -rf "$DEST"
mkdir -p "$DEST"

copy_dir() {
  local src=$1
  local dest=$2
  mkdir -p "$dest"

  rsync -a \
    --info=progress2 \
    --exclude-from="$IGNORE_FILE" \
    --copy-links \
    "$src/" "$dest/"
}

copy_dir "$FRONTEND_SRC" "$DEST/$(basename "$FRONTEND_SRC")"
copy_dir "$BACKEND_SRC"  "$DEST/$(basename "$BACKEND_SRC")"
copy_dir "$PIPELINE_SRC" "$DEST/$(basename "$PIPELINE_SRC")"

# if [[ -f "$ECOSYSTEM_SRC" ]]; then
#   mkdir -p "$DEST"
#   rsync -a --copy-links "$ECOSYSTEM_SRC" "$DEST/"
# fi

echo
echo "=== Final structure in $DEST ==="
find "$DEST" -type f
