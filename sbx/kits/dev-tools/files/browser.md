# ブラウザ操作

- ブラウザ操作には `agent-browser-host` を使う。起動前に `agent-browser skills get core` を読み、その手順に従う。
- 接続できないときは host で `sbx-chrome` を起動し、対象 sandbox に `sbx-browser-allow <sandbox-name>` を設定する。
- `sbx-chrome` は専用の Chrome プロファイルを使う。必要なサイトにはそのプロファイルでログインする。
- headless の使い捨てブラウザでよい場合は、通常の `agent-browser` を使う。
