# Windowsの導入手順

[概要](../../README.md) / [Windows](windows.md) / [macOS](macos.md) / [動作確認](verify.md)

Windowsでは「Windows Terminal」というアプリを開き、その中の「Ubuntu」で普段の作業をします。UbuntuはWSLという仕組みで動きます。

### 1. Windows側のアプリを用意する

**実行する場所：WindowsのPowerShell。Ubuntuではありません。**

スタートメニューで「PowerShell」を検索し、「管理者として実行」を選びます。次を1行ずつ実行してください。

```powershell
winget install --id Microsoft.WindowsTerminal --exact --source winget
wsl --install -d Ubuntu
```

既にインストールされていると表示されたものは、そのまま次へ進んで構いません。再起動を求められたらWindowsを再起動します。

普段の作業はUbuntuで行います。ショートカットはHerdrの設定で管理します。

### 2. Ubuntuを開く

Windows Terminalを開き、タブの右にある「∨」から「Ubuntu」を選びます。初回はUbuntu用のユーザー名とパスワードを作成してください。

以降は、特に「Windows側」と書いてある箇所以外、**Ubuntuのタブで実行**します。

次を実行して、インストールに必要なものを用意します。

```bash
sudo apt update
sudo apt install -y build-essential procps curl file git zsh
```

`sudo`で求められるのはUbuntuのパスワードです。入力中に文字が表示されなくても、そのまま入力してEnterを押してください。

### 3. Homebrewを入れる

Homebrewは、この設定で使うツールをまとめてインストールするためのアプリです。

**実行する場所：Ubuntuのタブ。**

```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

画面の案内に従って進めます。完了したら、同じタブで次を実行してください。

```bash
eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"
brew --version
```

Homebrewのバージョンが表示されれば次へ進めます。既に`brew --version`が使える場合は、この手順を飛ばせます。

### 4. 設定ファイルとツールを入れる

**実行する場所：Ubuntuのタブ。**

```bash
git clone https://github.com/kikuzak/dotfiles.git ~/dotfiles
cd ~/dotfiles
bash scripts/bootstrap.sh --packages
```

Zsh、Herdr、Lazygit、Yazi、検索ツール、Codex CLI、Claude Codeなどがインストールされます。完了して入力待ちに戻るまで待ってください。

既に`~/dotfiles`がある場合は、`git clone`の代わりに次を実行します。

```bash
cd ~/dotfiles
git pull
bash scripts/bootstrap.sh --packages
```

### 5. 設定を反映する

**実行する場所：引き続きUbuntuのタブ。**

既に自分でZshなどを設定している場合は、[既存設定のバックアップ](../troubleshooting.md#既存設定をバックアップしたい)を先に行ってください。

```bash
cd ~/dotfiles
bash scripts/bootstrap.sh --preview
bash scripts/bootstrap.sh --apply
```

`--preview`では、変更する設定が表示されます。まだ設定がないPCでは、新しく作る内容が表示されます。表示が終わったら`--apply`で反映します。

個人用のCodex共通設定`~/.codex/AGENTS.md`も反映対象です。既に書いたものがある場合は、[個人用AGENTS.mdのガイド](../agents.md)を読んで統合してください。

上書きするか聞かれた場合、このリポジトリの設定を使うなら`overwrite`と入力してEnterを押してください。詳しくは[上書き確認が出た](../troubleshooting.md#上書き確認が出た)を参照してください。

### 6. 次回からUbuntuのZshで開くようにする

**実行する場所：Ubuntuのタブ。**

Ubuntuの既定シェルをZshに変更します。Windows TerminalでUbuntuを既定に選ぶだけでは、この変更は行われません。

```bash
chsh -s /usr/bin/zsh
```

Ubuntuのパスワードを求められたら入力してください。これで次回Ubuntuを開いたときから、`z`や`lg`を使うための設定が読み込まれます。

続いてWindows Terminalの「設定」を開き、次を設定します。

1. 左側の「Ubuntu」を選びます。
2. 「コマンドライン」を`wsl.exe -d Ubuntu`にします。既に`wsl.exe -d Ubuntu --exec zsh -l`を設定済みなら、そのままでも使えます。
3. 「スタートアップ」で「既定のプロファイル」を「Ubuntu」にします。
4. 保存します。

Ubuntuの名前が異なる場合は、Windows側のPowerShellで`wsl -l -q`を実行して確認し、コマンド中の`Ubuntu`をその名前に置き換えてください。

今開いているUbuntuのタブでも、次で新しい設定に切り替えられます。

```bash
exec zsh -l
```

### 7. 表示用のフォントを設定する

**操作する場所：Windows側のブラウザーとWindows Terminal。**

1. [Nerd Fontsのダウンロードページ](https://www.nerdfonts.com/font-downloads)から「JetBrainsMono」をダウンロードします。
2. ダウンロードしたファイルを展開し、使う`.ttf`ファイルを右クリックして「インストール」を選びます。
3. Windows Terminalを開き直し、「設定 → Ubuntu → 外観」でフォントを「JetBrainsMono Nerd Font」または「JetBrainsMono Nerd Font Mono」にします。

同じ「外観」画面で、「配色」を「One Half Dark」にすると、黒に近いグレーを基調にした表示になります。HerdrとStarshipもそれに合わせた配色です。

これは画面に表示する記号を整える設定です。後回しにしても、コマンドやショートカットは使えます。

これでWindows側の導入は完了です。[動作を確認する](verify.md#動作を確認する)へ進んでください。
