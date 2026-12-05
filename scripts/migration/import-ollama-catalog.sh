#!/usr/bin/env bash
# Import the exact public catalog snapshot. No DNS, publishing, or storefront writes.
set -euo pipefail
SOURCE_REPO=https://github.com/funtech64/nocloudgpt-html.git
SOURCE_SHA=09b0b4cf9117ce5d31480637f927eaee4f2dbd0b
TARGET_BRANCH=migration/ollama-catalog-20261205
paths=(models brand scripts/catalog package.json favicon.svg styles.css)
cd "$(git rev-parse --show-toplevel)"
test "$(git branch --show-current)" = "$TARGET_BRANCH"
test -z "$(git status --porcelain)"
git fetch --no-tags --depth=1 "$SOURCE_REPO" "$SOURCE_SHA"
test "$(git rev-parse FETCH_HEAD)" = "$SOURCE_SHA"
test "$(git rev-parse "$SOURCE_SHA:models")" = 61c0df583697febe006007c852f384330ca0e92e
test "$(git ls-tree -r --name-only "$SOURCE_SHA" -- models | wc -l | tr -d ' ')" = 1438
for path in "${paths[@]}"; do
  if git cat-file -e "HEAD:$path" 2>/dev/null; then
    if [ "$(git rev-parse "HEAD:$path")" != "$(git rev-parse "$SOURCE_SHA:$path")" ]; then
      echo "Refusing to overwrite a different existing path: $path" >&2
      exit 1
    fi
  elif [ -e "$path" ]; then
    echo "Refusing to overwrite an untracked path: $path" >&2
    exit 1
  fi
done
git restore --source="$SOURCE_SHA" --staged --worktree -- "${paths[@]}"
tree="$(git write-tree)"
for path in "${paths[@]}"; do
  test "$(git rev-parse "$tree:$path")" = "$(git rev-parse "$SOURCE_SHA:$path")"
done
python3 - <<'PY'
import json
from pathlib import Path
m = json.loads(Path("models/data/P4-Public-Catalog/manifest.json").read_text())
assert m["counts"]["siteFamilies"] == 228
assert m["counts"]["models"] == 235
print("Verified original catalog manifest:", json.dumps(m["counts"], sort_keys=True))
PY
if git diff --cached --quiet; then
  echo "Exact catalog already present."
  exit 0
fi
git config user.name "github-actions[bot]"
git config user.email "41898282+github-actions[bot]@users.noreply.github.com"
git commit -m "Import exact NoCloudGPT Ollama catalog snapshot (review only)"
git push origin "HEAD:refs/heads/$TARGET_BRANCH"
echo "Verified and pushed exact model, artwork, and generator paths to review branch."
