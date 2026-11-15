#!/usr/bin/env bash
# Checks every iot.mi.com page URL listed in the docs index. Needs normal internet access + curl.
# Usage: bash tests/check-docs-links.sh
set -u
IDX="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)/skills/vela-js-skill/knowledge/vela-docs-index.md"
bad=0; n=0
while IFS= read -r url; do
  n=$((n+1))
  code="$(curl -s -o /dev/null -L -w '%{http_code}' --max-time 20 "$url" || echo 000)"
  if [ "$code" != "200" ]; then echo "FAIL $code $url"; bad=$((bad+1)); fi
done < <(grep -oE 'https://iot\.mi\.com/vela/quickapp/en/[^` )|]*' "$IDX" | sort -u)
echo "checked $n URLs, $bad failed"
[ "$bad" -eq 0 ]
