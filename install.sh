#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")" && pwd)"
SRC="$ROOT/karabiner/keyboard-souji-surukun.json"
ASSETS_DIR="${KARABINER_ASSETS_DIR:-$HOME/.config/karabiner/assets/complex_modifications}"
DEST="$ASSETS_DIR/keyboard-souji-surukun.json"

if ! command -v jq >/dev/null 2>&1; then
  echo "keyboard-souji-surukun: jq が必要です（brew install jq）" >&2
  exit 1
fi

if [[ ! -f "$SRC" ]]; then
  echo "keyboard-souji-surukun: ルール定義がありません: $SRC" >&2
  exit 1
fi

if ! jq -e '.rules | length > 0' "$SRC" >/dev/null; then
  echo "keyboard-souji-surukun: ルール定義が空です: $SRC" >&2
  exit 1
fi

CLI_CANDIDATES=(
  "/Library/Application Support/org.pqrs/Karabiner-Elements/bin/karabiner_cli"
  "/Applications/Karabiner-Elements.app/Contents/Helpers/karabiner_cli"
)
for cli in "${CLI_CANDIDATES[@]}"; do
  if [[ -x "$cli" ]]; then
    "$cli" --lint-complex-modifications "$SRC" || true
    break
  fi
done

mkdir -p "$ASSETS_DIR"
cp -f "$SRC" "$DEST"
echo "keyboard-souji-surukun: $DEST に配置しました"

cat <<'EOF'
keyboard-souji-surukun: 次の手順（初回のみ）

  1. Karabiner-Elements → Complex Modifications → Add rule
  2. 一覧から「keyboard-souji-surukun」を選んでプロファイルに追加
  3. 普段はルールを「無効」のままにし、拭くときだけ「有効」にする
  4. 終わったら「無効」に戻す（無効の状態は再起動後も維持されます）

EOF
echo "keyboard-souji-surukun: install 完了"
