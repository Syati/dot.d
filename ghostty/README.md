# 貼り付けと yank のキー設定

対象は Ghostty → herdr → Claude Code / Codex。ターミナルは画像を渡せないため、画像はアプリが `Ctrl+V` を受けて自分で読む。

| キー | 動作 |
|---|---|
| `Cmd+Y` | テキストも画像も貼り付け |
| `Ctrl+V` | 画像貼り付け (Claude / Codex) |
| `Ctrl+Y` | アプリの yank |

## Cmd+Y の流れ

- テキストあり: Ghostty が貼り付ける。
- テキストなし: `performable:` により Ghostty がキーを通し、herdr が `Ctrl+V` に変換してペインに送る。

## 設定箇所

| ファイル | 内容 |
|---|---|
| `ghostty/config` | `performable:cmd+y=paste_from_clipboard`。`ctrl+y` は割り当てない |
| `herdr/config.toml` | `cmd+y` の `[[keys.command]]` |
| `~/.codex/config.toml` (管理外) | `[tui.keymap.editor]` の `yank = "ctrl-y"` |
| `~/.claude/keybindings.json` (管理外) | `"ctrl+v": "chat:imagePaste"` |

## 注意

- herdr の外では、`Cmd+Y` で画像は貼れない想定。`Ctrl+V` を使う。
- Claude の `Ctrl+K` などで消した文字列は、クリップボードに入らない。
- Ghostty の再読み込みは `Ctrl+Alt+Cmd+X` → `R`、herdr は `herdr server reload-config`。
