#!/usr/bin/env bash
# Copies the shared playbook into each skill folder and rebuilds the upload zips in dist/.
# Run from anywhere: ./scripts/build-skills.sh
set -euo pipefail
cd "$(dirname "$0")/.."
mkdir -p dist
for dir in skills/*/; do
  name=$(basename "$dir")
  cp project/playbook.md "$dir/playbook.md"
  rm -f "dist/$name.zip"
  (cd skills && zip -qrX "../dist/$name.zip" "$name")
  echo "built dist/$name.zip"
done
rm -f dist/bible-template.zip
zip -qrX dist/bible-template.zip bible-template
echo "built dist/bible-template.zip"
