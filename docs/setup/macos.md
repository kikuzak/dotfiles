# macOSの導入手順

[概要](../../README.md) / [Windows](windows.md) / [macOS](macos.md) / [動作確認](verify.md)

Macでは、標準の「ターミナル」アプリを使います。

### 1. インストールに必要なものを用意する

**実行する場所：Macの「ターミナル」。**

```bash
xcode-select --install
```

インストール画面が開いたら完了まで進めます。既にインストール済みと表示された場合は次へ進んでください。

### 2. Homebrewを入れる

**実行する場所：Macの「ターミナル」。**

```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

画面の案内に従って進めます。完了後、次をまとめて実行してください。Apple SiliconとIntelのどちらのMacでも使えます。

```bash
if [ -x /opt/homebrew/bin/brew ]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
else
  eval "$(/usr/local/bin/brew shellenv)"
fi
brew --version
```

Homebrewのバージョンが表示されれば次へ進めます。既に`brew --version`が使える場合は、この手順を飛ばせます。

### 3. 設定ファイルとツールを入れる

**実行する場所：Macの「ターミナル」。**

```bash
git clone https://github.com/kikuzak/dotfiles.git ~/dotfiles
cd ~/dotfiles
bash scripts/bootstrap.sh --packages
```

必要なツールに加えて、表示用フォントがインストールされます。ショートカットはHerdrの設定で管理します。

既に`~/dotfiles`がある場合は、`git clone`の代わりに次を実行します。

```bash
cd ~/dotfiles
git pull
bash scripts/bootstrap.sh --packages
```

### 4. 設定を反映する

既に自分でZshなどを設定している場合は、[既存設定のバックアップ](../troubleshooting.md#既存設定をバックアップしたい)を先に行ってください。

```bash
cd ~/dotfiles
bash scripts/bootstrap.sh --preview
bash scripts/bootstrap.sh --apply
chsh -s /bin/zsh
exec zsh -l
```

`--preview`で変更内容を表示し、`--apply`で反映します。`chsh`ではMacのログインパスワードを求められる場合があります。既にZshを使っているという表示は問題ありません。

個人用のCodex共通設定`~/.codex/AGENTS.md`も反映対象です。既に書いたものがある場合は、[個人用AGENTS.mdのガイド](../agents.md)を読んで統合してください。

上書き確認が出たら、[上書き確認が出た](../troubleshooting.md#上書き確認が出た)を参照してください。

### 5. フォントとOptionキーを設定する

ターミナルの「設定 → プロファイル」で、使用するプロファイルを選びます。

1. 「テキスト」で、フォントを「JetBrainsMono Nerd Font」または「JetBrainsMono Nerd Font Mono」にします。
2. 「キーボード」で「Optionキーをメタキーとして使用」を有効にします。

これで、HerdrのAltショートカットをMacのOptionキーで操作できます。

これでMac側の導入は完了です。
