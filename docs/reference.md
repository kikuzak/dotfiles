# 設定の補足資料

導入は[Windowsの手順](setup/windows.md)または[macOSの手順](setup/macos.md)を参照してください。文書全体の案内は[README](../README.md)にあります。

## 管理するファイル

`home/`以下をchezmoiでホームへ配置します。例えば`home/dot_zshrc`は`~/.zshrc`になります。README、Brewfile、scripts、windows、docsはホームへ配置しません。

| ファイル | 内容 |
|---|---|
| `~/.zprofile` | ログイン時にHomebrewを使えるようにする |
| `~/.zshrc` | シェル、履歴、補完、各ツールの読み込み |
| `~/.config/herdr/config.toml` | Herdr内のキー設定。OSに応じて生成 |
| `~/.config/zsh/shortcuts.zsh` | Herdr内でだけ使う検索用の補助処理 |
| `~/.config/zsh/highlighting.zsh` | 入力するコマンド・文字列・オプションの色分け |
| `~/.config/starship.toml` | プロンプト表示 |
| `~/.config/lazygit/config.yml` | Lazygitの表示 |
| `~/.config/yazi/yazi.toml` | Yaziの表示 |
| `~/.codex/AGENTS.md` | Codexを各プロジェクトで使うときの個人共通の作業方針 |

`~/.zshrc.local`と`~/.zprofile.local`は端末ごとの追加設定用です。APIキー、SSH秘密鍵、AIの認証情報や会話履歴は共有しません。

`XDG_CONFIG_HOME`は`~/.config`に固定しています。macOSのLazygitもこの設定を使います。言語バージョンは各プロジェクトの`mise.toml`で指定します。

Herdrは`terminal.default_shell`でZshを指定し、`shell_mode = "login"`で開きます。サーバーをBashから起動していた場合でも、新しいペインはZsh設定を読み込みます。既存のペインは置き換えません。

入力色は`zsh-syntax-highlighting`を`.zshrc`の最後で読み込んで設定します。コマンドの存在を調べて色分けしますが、実行の成功やオプションの有効性を保証するものではありません。

## 検索ショートカットの範囲

検索キーの登録場所はHerdrの`[[keys.command]]`です。Windows Terminalのキー登録やHammerspoonは使いません。

Herdrが検索キーを受け取ると、対象ペインへ内部キーF6 / F7を送ります。Zshの補助処理は`HERDR_PANE_ID`がある場合だけ有効になります。Herdr外ではF6 / F7の検索も登録しません。ディレクトリ移動は元のZshで実行し、入力途中のコマンドは保持します。

コマンドを入力できるZshのペインで使います。エディタやAI CLIの操作中は、そのアプリが内部キーを受け取るため、検索にはシェルのペインを選んでください。

Shift+/を`?`、Shift+.を`>`として報告するターミナルにも対応するため、Herdrではそれぞれ両方の表現を登録します。ブランチ検索はCtrl+Shift+.（MacはCmd+Shift+.）で実行します。

YaziはCtrl+Shift+Y（MacはCmd+Shift+Y）でHerdrのポップアップとして起動します。従来のAlt+Yも残しています。

テーマはTokyo Nightを基に、`theme.custom.sidebar_bg`で左サイドバーを濃紺、`active_row_bg`でアクティブ行を青、`selection_bg`で移動中の選択行を青にしています。設定対象はHerdr内の表示です。

## 指定キーを受信できるかはターミナルに依存する

Herdrは、外側のターミナルから届いたキーだけを処理できます。標準Terminal.appはCmdキーをシェルへ渡さないため、設定に`cmd+shift`を書くだけではCmd版は使えません。従来のキー入力方式ではCtrl+ShiftもCtrlだけの入力と同じになる場合があります。

このリポジトリでは指定されたキーをHerdrに登録しますが、届かないキーをOS全体で変換する設定は追加しません。物理キーでの動作と、Herdr内の処理自体の検証は区別します。

## ブランチ検索

現在のGit作業ツリー内で使います。ローカルブランチは`git checkout`、リモート追跡ブランチは`git checkout --track`で切り替えます。リモート一覧は取得済みの情報を使い、自動fetchはしません。未コミット変更との衝突時などはGitのエラーを表示して停止し、強制切り替えはしません。

## 以前のターミナル全体への登録を撤去する

[トラブル対応](troubleshooting.md#以前のキー登録を取り消す)の`bash scripts/remove-legacy-shortcuts.sh`は、以前の版を適用した人向けの復旧用です。新規導入には不要です。

Windows側の削除は、以前の登録で作った`User.DotfilesDirectorySearch`と`User.DotfilesBranchSearch`というIDだけが対象です。PowerShell 7はその以前の設定を削除するためだけに使います。Windows Terminal Previewなど、設定の保存先が異なる場合は次のように指定します。

```bash
cd ~/dotfiles
bash scripts/remove-legacy-shortcuts.sh -SettingsPath 'C:\実際の保存先\settings.json'
```

Mac側では、以前配布した`~/.hammerspoon/init.lua`のSHA-256を確認してからバックアップして無効にします。手動で編集されている場合は自動変更しません。Hammerspoon自体のアンインストールはしません。

## chezmoiの保存場所

各導入ガイドでは、`~/dotfiles`を保存場所にして`bootstrap.sh`から操作します。スクリプトはこのリポジトリを`--source`で指定します。chezmoiの標準保存場所は変更しません。

## 検証と制限

`python3 scripts/check-shortcuts.py`で、ローカル・リモートブランチの切替、キャンセル、Git管理外、空リポジトリ、未コミット変更の保護、同じシェルでのディレクトリ移動、Herdr外に検索キーを登録しないことを確認します。

TOMLとシェルの構文、chezmoiの両OS向けの生成も確認しました。一時ホーム・専用セッションのHerdr 0.9.5で両OS向けの設定を読み込み、警告なしで適用できることを確認しました。これは物理キーの受信を保証する検証ではありません。

復旧コマンドは、一時的なWindows設定とホームで検証しました。以前追加したIDだけの削除、繰り返し実行、Macの未編集設定のバックアップと無効化、編集済み設定の保護を確認しました。

Macの実機キー入力と各AIサービスへのログインは未検証です。

配色の変更では、実際の`zsh-syntax-highlighting`で、既知コマンドが緑、不明コマンドが赤、通常の引数やパスが白、引用符付きの文字列が黄色、オプションが青になることを確認しました。Bashの環境変数を引き継いだ専用Herdrサーバーでも、新規ペインがZshを起動し、`lg`・`zi`・`z`とハイライト、検索用ウィジェットを読み込むことを確認しました。物理キーの受信可否はこの検証には含みません。

従来の設定では、専用HerdrクライアントへCtrl+Shift+/・Ctrl+Shift+?・旧ブランチ検索キーのCtrl+Shift+Bを送り、検索ウィジェットまでの実行を検証しました。今回変更したCtrl+Shift+.・Ctrl+Shift+Yと配色は設定の構文確認までで、実機での操作・見た目は未確認です。

## 公式資料

- [Homebrew](https://brew.sh/)
- [Windows Terminalの設定](https://learn.microsoft.com/ja-jp/windows/terminal/customize-settings/profile-general)
- [Terminal.appのキーボード設定](https://support.apple.com/en-om/guide/terminal/trmlkbrd/mac)
- [Herdrの設定](https://herdr.dev/tui/docs/configuration/)
- [Herdrのキー入力と制約](https://herdr.dev/tui/docs/keyboard/)
- [Herdrのペイン操作](https://herdr.dev/tui/docs/cli-reference/)
- [Codex CLIのHomebrewパッケージ](https://formulae.brew.sh/cask/codex)
- [Claude CodeのHomebrewパッケージ](https://formulae.brew.sh/cask/claude-code)
