# macOS / Windows WSL2 dotfiles

ChatGPTの「ターミナル環境のおすすめ」で話した構成を、chezmoiで共有するリポジトリです。

| 役割 | macOS | Windows |
|---|---|---|
| ターミナル | 標準のTerminal.app | Windows Terminal → WSL2 Ubuntu |
| 画面分割・ワークスペース | Herdr TUI | Herdr TUI（WSL内） |
| シェル・プロンプト | Zsh + Starship | Zsh + Starship（WSL内） |
| パッケージ・設定管理 | Homebrew + chezmoi | Homebrew + chezmoi（WSL内） |
| 共通ツール | Lazygit / delta / Yazi / fzf / zoxide / mise / rg / fd / bat / just / Neovim | 同左 |

設定ファイルを用意した段階です。このリポジトリを作成するだけでは、現在のホームディレクトリやWindowsの設定は変わりません。

## 1. 前提を用意する

### Windows

未導入なら管理者PowerShellで実行し、案内に従って再起動・Ubuntuのユーザー作成を済ませます。

```powershell
wsl --install -d Ubuntu
```

以降のシェル操作は**Ubuntu内**で行います。

```bash
sudo apt update
sudo apt install -y build-essential procps curl file git zsh
```

### macOS / WSL共通

[Homebrew公式](https://brew.sh/)の手順でHomebrewを導入します。macOSで要求された場合はCommand Line Toolsも導入し、インストーラー末尾の`brew shellenv`の案内を実行してください。

WindowsではWindows側に「JetBrainsMono Nerd Font」をインストールしてください。WSL内へのフォント配置だけではWindows Terminalで選択できません。macOS側はBrewfileに含めています。

## 2. ツールをインストールする

macOSとWSLのそれぞれでリポジトリをcloneします。WSLではLinux側にcloneしてください。

```bash
git clone https://github.com/kikuzak/dotfiles.git ~/dotfiles
cd ~/dotfiles
bash scripts/bootstrap.sh --packages
```

このWindowsフォルダに作成した内容を、cloneせずにWSLから試す場合は、先にWSLのホームへコピーします（`kazuk`はWindowsのユーザー名）。

```bash
cp -R /mnt/c/Users/kazuk/dotfiles ~/dotfiles
cd ~/dotfiles
bash scripts/bootstrap.sh --packages
```

既に`~/dotfiles`がある場合はコピーせず、必要な変更を取り込んでください。`--packages`はBrewfileのツールをインストールします。設定の適用は別操作です。

## 3. 差分を確認して適用する

```bash
cd ~/dotfiles
bash scripts/bootstrap.sh --preview
bash scripts/bootstrap.sh --apply
zsh -l
```

既存の`.zshrc`などがあれば適用前にバックアップしてください。`diff`で表示された対象ファイルは適用時に置き換わります。管理対象外の設定ファイルを削除する設定はありません。

スクリプトは常にこのcheckoutを`--source`で指定します。chezmoiの標準sourceディレクトリは変更しません。この方式では今後もリポジトリ内から上記スクリプトを実行してください。

macOSでログインシェルを変更する場合は、`command -v zsh`のパスが`/etc/shells`に登録されていることを確認してから`chsh -s <そのパス>`を実行します。OS標準の`/bin/zsh`でも使えます。Windows Terminal側は次のプロファイルがZshを直接起動するため、`chsh`は不要です。

### Windows Terminal

`windows/terminal-profile.example.json`は**単体のプロファイル例**です。Windows Terminalの「設定 → JSONファイルを開く」で、既存の`profiles.list`配列にオブジェクトとして追加するか、既存Ubuntuプロファイルに項目を取り込んでください。`settings.json`全体を置き換えるファイルではありません。

`wsl -l -q`でディストリビューション名を確認し、`Ubuntu`と異なる場合は`commandline`を修正します。そのプロファイルを既定に設定すると、以後はWSLのZshで開きます。

### macOS Terminal.app

標準の「ターミナル」を使用します。「設定 → プロファイル」で使用するプロファイルを選び、フォントを「JetBrainsMono Nerd Font」に設定してください。「キーボード」で「Optionキーをメタキーとして使用」を有効にすると、HerdrのAltショートカットをOptionキーで操作できます。Terminal.appの設定は手動で行います。

## 4. 操作

Zshで`h`（または`herdr`）を実行します。Herdrは自動起動しないので、通常のシェルもそのまま使えます。

| キー | Herdr内の操作 |
|---|---|
| Alt+V / Alt+S | 左右分割 / 上下分割 |
| Alt+X / Alt+Z | ペインを閉じる / 最大化切替 |
| Alt+B | サイドバー切替 |
| Alt+1〜9 | タブ切替 |
| Alt+Shift+1〜9 | ワークスペース切替 |
| Alt+G / Alt+Y | Lazygit / Yaziのポップアップ |
| Alt+C / Alt+A | Claude Code / Codexの一時ペイン |
| Ctrl+B → ? | 有効なキー一覧 |
| Ctrl+B → Shift+R | 設定再読込 |

macOSでは上記のメタキー設定後、OptionをAltとして使います。Altのショートカットが反応しない場合は、ターミナル・OS側の割り当てやキーボード配列を確認してください。特に数字＋Shiftは配列による違いがあります。Herdrの`[keys]`で`prefix+v`のように変更すれば、Ctrl+B → Vという操作にもできます。Herdr内ではAlt+CをHerdrが受け取るため、fzfのディレクトリ検索は通常シェルで使ってください。

| コマンド・キー | Zshでの操作 |
|---|---|
| `lg` | Lazygit |
| `y` | Yaziを閉じた先のディレクトリへ移動 |
| `z <名前>` / `zi` | zoxideによる移動 / 対話選択 |
| Ctrl+R / Ctrl+T | fzfで履歴 / ファイル検索 |

## 5. 開発フォルダと端末ごとの差

作業フォルダはプロジェクトごとに自由に選べます。`C:\projects`や`~/projects`の作成は不要です。`cd`や`z`、`zi`、Yaziで目的のフォルダへ移動してから`h`を実行します。この設定は起動時の作業フォルダを変更せず、固定のプロジェクトパスも定義しません。

WSLからWindows側を開く場合は、実際のパスを`/mnt/<ドライブ文字>/...`として指定します。Windows/Linux両方のGitを同じcheckoutで交互に使う場合は、リポジトリの`.gitattributes`や改行設定を確認してください。この設定では既存のGit設定やユーザー名・メールアドレスを変更しません。

端末ごとの追加設定は`~/.zshrc.local`、ログイン時の追加設定は`~/.zprofile.local`に記述できます。これらはchezmoiで管理しません。`XDG_CONFIG_HOME`は両OSで`~/.config`に固定しています。macOSのLazygitもこの配下を使います。miseはZshに組み込み済みですが、言語バージョンは各プロジェクトの`mise.toml`で指定してください。

Claude CodeとCodexのCLIインストール・ログインは各端末で別途行ってください。このリポジトリにはAPIキー、SSH秘密鍵、AIの認証情報や会話履歴を含めません。AIの利用ルールやSkillsも今回新規に共通化していません。

## 6. 更新

このcheckoutを使う場合：

```bash
cd ~/dotfiles
git pull
bash scripts/bootstrap.sh --preview
bash scripts/bootstrap.sh --apply
# パッケージ一覧が変わったとき
bash scripts/bootstrap.sh --packages
```

chezmoiの標準ディレクトリにcloneして管理したい2台目では、代わりに次の流れでも使えます。

```bash
brew install chezmoi
chezmoi init https://github.com/kikuzak/dotfiles.git
cd "$(chezmoi source-path)/.."
bash scripts/bootstrap.sh --packages
chezmoi diff
chezmoi apply
# 以後、標準sourceを使っている端末ではこちらでも更新可能
chezmoi update
```

`home/`以下だけがホームへの配置対象です。Brewfile・scripts・windows・このREADMEは配置されません。

## 参照・検証

- 元の[「ターミナル環境のおすすめ」](https://chatgpt.com/c/6b1a7e4f-23bc-83ee-b13f-b13019f47278)
- [Herdr TUI 設定仕様](https://herdr.dev/tui/docs/configuration/)
- [Herdrキー設定リファレンス](https://herdr.dev/tui/docs/config-reference/)
- [HomebrewのHerdrパッケージ](https://formulae.brew.sh/formula/herdr)
- [Terminal.appのキーボード設定（Apple）](https://support.apple.com/en-om/guide/terminal/trmlkbrd/mac)
- [chezmoiのソースルート](https://www.chezmoi.io/reference/special-files/chezmoiroot/)

作成時に以下を確認しました。

- TOML・YAML・JSONの構文確認、およびBash導入スクリプトの`bash -n`が成功。
- chezmoi v2.75.0で、一時ディレクトリへの`apply`と`verify`が成功。
- 管理対象は`.zprofile`・`.zshrc`・共通ツール設定のみ。READMEやBrewfileはホームに配置されないことを確認。

macOS / WSLでのZsh起動、実際の描画・Altキー入力・AIログインは未検証です。各端末で確認してください。
