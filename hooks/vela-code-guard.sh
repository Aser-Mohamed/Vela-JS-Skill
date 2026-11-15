#!/usr/bin/env bash
# PostToolUse hook (Write | Edit | MultiEdit) — flags forbidden content in freshly written .ux files.
# PostToolUse cannot undo the write; exit 2 feeds stderr back to Claude so it fixes the file at once.

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=lib.sh
. "$DIR/lib.sh"

FILE="$(norm_path "$(json_get '.tool_input.file_path' 'file_path')")"
case "$FILE" in *.ux) ;; *) exit 0 ;; esac
[ -f "$FILE" ] || exit 0

if grep -Eq '<icon_font|<icon-font' "$FILE" 2>/dev/null; then
  echo "Vela rule violation in $FILE: <icon_font> is forbidden. Use <image> with a real PNG instead (rules/vela-platform.md, stages/s3-coding.md)." >&2
  exit 2
fi
if grep -Eq "(from|require\()[[:space:]]*['\"](vue|react|angular|axios|lodash|moment|echarts|antd|element-ui|vant)(['\"/])" "$FILE" 2>/dev/null; then
  echo "Vela rule violation in $FILE: forbidden third-party library import. Only @system.* and @app.* imports are allowed (rules/vela-platform.md)." >&2
  exit 2
fi
exit 0
