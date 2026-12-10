# 設定の補足資料

導入の順番は[README](../README.md)を参照してください。このページは、設定を変更するときや、標準の手順で進められないときのための資料です。

## 管理するファイル

`home/`以下をchezmoiでホームディレクトリへ配置します。例えば`home/dot_zshrc`は`~/.zshrc`になります。README、Brewfile、scripts、windows、docsはホームへ配置しません。

| ファイル | 内容 |
|---|---|
| `~/.zprofile` | ログイン時にHomebrewを使えるようにする |
| `~/.zshrc` | シェル、履歴、補完、各ツール、ショートカットの読み込み |
| `~/.config/herdr/config.toml` | Herdrのキー設定 |
| `~/.config/zsh/shortcuts.zsh` | フォルダ移動・ブランチ検索 |
| `~/.config/starship.toml` | プロンプト表示 |
| `~/.config/lazygit/config.yml` | Lazygitの表示 |
| `~/.config/yazi/yazi.toml` | Yaziの表示 |
| `~/.hammerspoon/init.lua` | MacのTerminal.app用ショートカット。macOSだけに配置 |

`~/.zshrc.local`と`~/.zprofile.local`は端末ごとの追加設定用です。リポジトリでは管理しません。APIキー、SSH秘密鍵、AIの認証情報や会話履歴も共有しません。

`XDG_CONFIG_HOME`は`~/.config`に固定しています。macOSのLazygitもこの配下の設定を使います。miseはシェルに組み込みますが、言語バージョンは各プロジェクトの`mise.toml`で指定してください。

## Windows Terminalの設定ファイルを指定する

Windows Terminalの「設定 → JSONファイルを開く」で、使用中の`settings.json`を確認します。そのWindowsのパスを指定して、Ubuntuで次を実行します。

```bash
cd ~/dotfiles
bash scripts/setup-windows-shortcuts.sh -SettingsPath 'C:\実際の保存先\settings.json'
```

スクリプトは変更前のファイルを同じフォルダに`settings.json.backup-日時`という名前で保存します。既存の設定値は保持し、検索用のキー割り当てを追加・更新します。JSONのコメントと整形は保存時に変わります。

手動で登録する場合は、`windows/terminal-actions.example.json`にある`actions`と`keybindings`の各要素を、使用中の`settings.json`の同名の配列に追加します。ファイル全体を置き換えるものではありません。

`windows/terminal-profile.example.json`はUbuntu用プロファイルの例です。手動で登録する場合は`profiles.list`に要素として追加します。

## 検索ショートカットの仕組み

Windows TerminalとHammerspoonが、指定したキーをF6 / F7へ変換します。Herdrがそのキーをシェルへ渡し、Zshの検索機能を起動します。フォルダ移動は元のZshで実行するため、検索画面を閉じた後も移動先に留まります。入力途中のコマンドは保持します。

このため、F6 / F7自体もシェルで同じ検索を開きます。エディタやAI CLIを実行中は、そのアプリにF6 / F7が届きます。

ブランチ検索は現在のGit作業ツリー内で使います。ローカルブランチは`git checkout`、リモート追跡ブランチは`git checkout --track`で切り替えます。リモート一覧は取得済みの情報を使い、自動fetchはしません。未コミット変更と衝突するときや同名ブランチがあるときは、Gitのエラーを表示して停止します。強制切り替えはしません。

## chezmoiの使い方

READMEでは、`~/dotfiles`を保存場所にして`bootstrap.sh`から操作する方法に統一しています。スクリプトはこのリポジトリを`--source`で指定します。chezmoiの標準保存場所は変更しません。

chezmoiの標準保存場所で管理する場合は、代わりに次の方法でも使えます。READMEの方法とどちらか一方を選んでください。

```bash
brew install chezmoi
chezmoi init https://github.com/kikuzak/dotfiles.git
cd "$(chezmoi source-path)/.."
bash scripts/bootstrap.sh --packages
chezmoi diff
chezmoi apply
```

この方法を選んだ端末では、以後`chezmoi update`で設定を取得・反映できます。Windowsのショートカット登録とMacのHammerspoonの設定は、READMEと同じく必要です。

## 検証

- TOML・YAML・JSONの構文確認。
- Bash / Zshの構文確認。
- chezmoi v2.75.0で一時フォルダへ適用し、再検証。macOSだけにHammerspoon設定が配置されることを確認。
- UbuntuのZshで`python3 scripts/check-shortcuts.py`を実行し、ローカル・リモートブランチの切替、キャンセル、Git管理外、空リポジトリ、未コミット変更の保護、同じシェルでのディレクトリ移動とキー割り当てを確認。
- Windows Terminalの設定登録を一時ファイルで確認。既存値の保持、バックアップ、繰り返し実行を確認。
- READMEのBashコマンド28か所の構文と、文書内リンクを確認。`setup-windows-shortcuts.sh`をWSLから実行し、テスト用のWindows設定ファイルにキーが登録されることを確認。

macOS実機でのキー入力、Hammerspoonの許可画面、各AIサービスへのログインは未検証です。

## 公式資料

- [Homebrew](https://brew.sh/)
- [PowerShell 7のインストール](https://learn.microsoft.com/ja-jp/powershell/scripting/install/installing-powershell-on-windows)
- [Windows Terminalの設定](https://learn.microsoft.com/ja-jp/windows/terminal/customize-settings/profile-general)
- [Windows Terminalのキー割り当て](https://learn.microsoft.com/en-us/windows/terminal/customize-settings/actions)
- [Terminal.appのキーボード設定](https://support.apple.com/en-om/guide/terminal/trmlkbrd/mac)
- [Hammerspoon](https://www.hammerspoon.org/)
- [Herdrの設定](https://herdr.dev/tui/docs/configuration/)
- [Codex CLIのHomebrewパッケージ](https://formulae.brew.sh/cask/codex)
- [Claude CodeのHomebrewパッケージ](https://formulae.brew.sh/cask/claude-code)
- [chezmoiのソースルート指定](https://www.chezmoi.io/reference/special-files/chezmoiroot/)
