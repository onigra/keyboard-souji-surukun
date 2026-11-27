#!/usr/bin/env bash
set -euo pipefail
CONFIG="${KARABINER_CONFIG:-$HOME/.config/karabiner/karabiner.json}"
ASSETS_DEST="${KARABINER_ASSETS_DIR:-$HOME/.config/karabiner/assets/complex_modifications}/keyboard-souji-surukun.json"
MARKER='keyboard-souji-surukun:'

if ! command -v jq >/dev/null 2>&1; then
  echo "keyboard-souji-surukun: jq が必要です（brew install jq）" >&2
  exit 1
fi

if [[ -f "$ASSETS_DEST" ]]; then
  rm -f "$ASSETS_DEST"
  echo "keyboard-souji-surukun: $ASSETS_DEST を削除しました"
fi

if [[ ! -f "$CONFIG" ]]; then
  echo "keyboard-souji-surukun: $CONFIG がないためプロファイルの整理はスキップしました"
  echo "keyboard-souji-surukun: uninstall 完了"
  exit 0
fi

TMP="$(mktemp)"
jq --arg marker "$MARKER" '
  .profiles |= map(
    .complex_modifications.rules |= map(
      select((.description // "") | startswith($marker) | not)
    )
  )
' "$CONFIG" > "$TMP"
cp "$CONFIG" "${CONFIG}.bak.$(date +%Y%m%d%H%M%S)"
mv "$TMP" "$CONFIG"
echo "keyboard-souji-surukun: $CONFIG から keyboard-souji-surukun ルールを削除しました（バックアップ作成済み）"
echo "keyboard-souji-surukun: uninstall 完了"
