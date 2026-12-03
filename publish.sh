#!/usr/bin/env bash
# Publish media to GitHub Pages. Refuses non-media files and anything that looks like a secret.
set -euo pipefail
cd "$(dirname "$0")"
msg="${1:-media update}"
bad=$(git ls-files --others --modified --exclude-standard | grep -vE '\.(jpg|jpeg|png|gif|webp|svg|pdf|html|css|md)$|^\.nojekyll$|^publish\.sh$' || true)
if [ -n "$bad" ]; then echo "Refusing: not a media file:"; echo "$bad"; exit 1; fi
if git ls-files --others --modified --exclude-standard -z | xargs -0 -r grep -lIE 'gh[opsu]_[A-Za-z0-9]{20,}|sk-[A-Za-z0-9_-]{20,}|AKIA[0-9A-Z]{16}|BEGIN [A-Z ]*PRIVATE KEY|(password|secret|api[_-]?key|token)[[:space:]]*[:=]' 2>/dev/null; then
  echo "Refusing: a file above looks like it holds a secret."; exit 1
fi
big=$(git ls-files --others --modified --exclude-standard -z | xargs -0 -r find 2>/dev/null -maxdepth 0 -size +5M || true)
if [ -n "$big" ]; then echo "Refusing: over 5 MB (emails need small files):"; echo "$big"; exit 1; fi
git add -A
git commit -m "$msg" || { echo "Nothing to publish."; exit 0; }
git push
