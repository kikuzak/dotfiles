# 普段の使い方

[概要](../README.md) / [使い方](usage.md) / [更新](update.md) / [困ったとき](troubleshooting.md)

作業したいフォルダへ`cd`で移動して、`h`でHerdrを開きます。

入力中の文字は、使えるコマンドが緑、見つからないコマンドが赤、`'...'`や`"..."`で囲んだ文字列が黄色、`-a`や`--help`などのオプションが青になります。それ以外の通常の引数やパスは白です。これはZshの構文ハイライトで、Starshipはプロンプトの表示を担当します。オプションが青でも、そのコマンドに本当に存在するオプションかまでは検証しません。

| コマンド | 操作 |
|---|---|
| `h` | Herdrを起動 |
| `lg` | Lazygitを起動 |
| `y` | Yaziでフォルダを見る。終了後、そのフォルダへ移動 |
| `z 名前` | 訪問したことのあるフォルダへ移動 |
| `zi` | 訪問したことのあるフォルダを検索して移動 |
| `codex` / `claude` | AI CLIを起動 |

Herdrの操作は両OSで共通です。MacではAltをOptionに読み替えてください。

Herdrの配色はTokyo Nightを基に、左サイドバーを濃紺、選択行を青にしています。ターミナル部分と左の一覧を見分けやすくするための設定です。

| キー | 操作 |
|---|---|
| Alt+V / Alt+S | 左右に分割 / 上下に分割 |
| Alt+X / Alt+Z | ペインを閉じる / 最大化を切り替える |
| Alt+B | サイドバーを開閉 |
| Alt+1〜9 | タブを切り替える |
| Alt+Shift+1〜9 | ワークスペースを切り替える |
| Alt+G / Alt+Y | Lazygit / Yaziを一時的に開く |
| Alt+C / Alt+A | Claude Code / Codexを一時的なペインで開く |
| Ctrl+Bを押してから`?` | キー操作の一覧を表示 |

| 操作 | Windows / WSL | macOS |
|---|---|---|
| フォルダを検索して移動 | Ctrl+Shift+/ | Cmd+Shift+/ |
| ブランチを検索してcheckout | Ctrl+Shift+. | Cmd+Shift+. |
| Yaziを一時的に開く | Ctrl+Shift+Y | Cmd+Shift+Y |

Yaziは従来のAlt+Yでも開けます。Cmdキーなどがターミナルから届かない場合の制約は、[動作確認](setup/verify.md)を参照してください。

WSLからWindowsのフォルダを開くときは、`C:\`を`/mnt/c/`、`D:\`を`/mnt/d/`に読み替えます。例えば`C:\Users`なら次で移動できます。

```bash
cd /mnt/c/Users
```
