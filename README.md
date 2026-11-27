# キーボード掃除する君

キーボードを拭くときだけ、Karabiner-Elements の Complex Modifications でキー入力を止めるツールです。マウスとトラックパッドはそのまま使えます。

## 必要なもの

- [Karabiner-Elements](https://karabiner-elements.pqrrg/) **15.0 以降**（ルールの有効/無効 UIが必要）
- `jq`（`brew install jq`）

## 使い方

### 1. ルールを配置する

```bash
cd /path/to/keyboard-souji-surukun
./install.sh
```

`~/.config/karabiner/assets/complex_modifications/keyboard-souji-surukun.json` に ruleset がコピーされます。プロファイルは **自動では変更しません**。

### 2. Karabiner に追加する（初回だけ）

1. Karabiner-Elements → Complex Modifications → Add rule
2. keyboard-souji-surukun を選び、現在のプロファイルに追加
3. **プロファイル追加直後はルールが有効になるためキーが効かなくなります。すぐ無効にしてください**
4. 普段はルールを無効にしておいて、キーボードを掃除する時だけ有効にしてください

掃除中はキーボードからは解除できません。終わったらマウスで設定を開き、ルールを **無効** にしてください。

## 挙動

| 状態 | キーボード |
|------|------------|
| Add rule 前 | 通常 |
| ルール **無効** | 通常 |
| ルール **有効** | すべてのキー入力を無視 |
| Karabiner が動いていない | 通常（fail-open） |

ルールを無効のまま終了すると、Karabiner 再起動後も無効のままです。有効のまま終了すると、次回も有効のまま（キー停止が続く）です。

他のリマップより先に効かせたいときは、Complex Modifications の一覧で keyboard-souji-surukun を上の方に並べてください。

## アンインストール

```bash
./uninstall.sh
```

assets の `keyboard-souji-surukun.json` を削除し、プロファイルに残っているルールを `karabiner.json` から除去します（更新前に `.bak.タイムスタンプ` を作成します）。

## 環境変数

| 変数 | 既定 | 用途 |
|------|------|------|
| `KARABINER_ASSETS_DIR` | `~/.config/karabiner/assets/complex_modifications` | install のコピー先 |
| `KARABINER_CONFIG` | `~/.config/karabiner/karabiner.json` | uninstall が編集する設定 |

## dotfiles

`~/.config/karabiner` を dotfiles で管理している場合は、`assets/complex_modifications/keyboard-souji-surukun.json` も同期してください。Add rule でプロファイルに入ったルールは、マシンごとの `karabiner.json` に残ります。
