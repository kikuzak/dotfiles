# macOS・Windowsで同じターミナル環境を使う

Zsh、Herdr、Lazygit、Yazi、Codex CLI、Claude Codeなどを、両方のPCで同じ設定にするためのファイルです。

自分のOSの手順を、上から順に進めてください。コマンド欄は中身をコピーして実行できます。

- **Windowsに初めて入れる** → [Windowsの導入手順](#windowsの導入手順)
- **Macに初めて入れる** → [macOSの導入手順](#macosの導入手順)
- **すでに一度入れてある** → [設定を更新する](#設定を更新する)
- **途中で止まった** → [困ったとき](#困ったとき)

作業するプロジェクトの置き場所は自由です。`C:\projects`などの専用フォルダを作る必要はありません。以下の`~/dotfiles`は、設定ファイルを保存する場所です。

## Windowsの導入手順

Windowsでは「Windows Terminal」というアプリを開き、その中の「Ubuntu」で普段の作業をします。UbuntuはWSLという仕組みで動きます。

### 1. Windows側のアプリを用意する

**実行する場所：WindowsのPowerShell。Ubuntuではありません。**

スタートメニューで「PowerShell」を検索し、「管理者として実行」を選びます。次を1行ずつ実行してください。

```powershell
winget install --id Microsoft.WindowsTerminal --exact --source winget
winget install --id Microsoft.PowerShell --exact --source winget
wsl --install -d Ubuntu
```

既にインストールされていると表示されたものは、そのまま次へ進んで構いません。再起動を求められたらWindowsを再起動します。

PowerShell 7は、あとでWindows Terminalにショートカットを登録するときに使います。普段の作業はUbuntuで行います。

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

既に自分でZshなどを設定している場合は、[既存設定のバックアップ](#既存設定をバックアップしたい)を先に行ってください。

```bash
cd ~/dotfiles
bash scripts/bootstrap.sh --preview
bash scripts/bootstrap.sh --apply
```

`--preview`では、変更する設定が表示されます。まだ設定がないPCでは、新しく作る内容が表示されます。表示が終わったら`--apply`で反映します。

上書きするか聞かれた場合、このリポジトリの設定を使うなら`overwrite`と入力してEnterを押してください。詳しくは[上書き確認が出た](#上書き確認が出た)を参照してください。

### 6. Windows Terminalにショートカットを登録する

**実行する場所：引き続きUbuntuの`~/dotfiles`。WindowsのPowerShellへ移動する必要はありません。**

```bash
bash scripts/setup-windows-shortcuts.sh
```

このコマンドが、Windows側に次の2つのキーを登録します。Windows Terminalの設定は、変更前に自動でバックアップされます。

| キー | 操作 |
|---|---|
| Ctrl+Shift+/ | 訪問したことのあるフォルダを検索して移動 |
| Ctrl+Shift+B | Gitブランチを検索して切り替え |

`Installed Ctrl+Shift+/ and Ctrl+Shift+B`と表示されれば登録完了です。繰り返し実行しても、同じ登録は増えません。

### 7. 次回からUbuntuのZshで開くようにする

Windows Terminalの「設定」を開き、次を設定します。

1. 左側の「Ubuntu」を選びます。
2. 「コマンドライン」を`wsl.exe -d Ubuntu --exec zsh -l`に変更します。
3. 「スタートアップ」で「既定のプロファイル」を「Ubuntu」にします。
4. 保存します。

Ubuntuの名前が異なる場合は、Windows側のPowerShellで`wsl -l -q`を実行して確認し、コマンド中の`Ubuntu`をその名前に置き換えてください。

今開いているUbuntuのタブでも、次で新しい設定に切り替えられます。

```bash
exec zsh -l
```

### 8. 表示用のフォントを設定する

**操作する場所：Windows側のブラウザーとWindows Terminal。**

1. [Nerd Fontsのダウンロードページ](https://www.nerdfonts.com/font-downloads)から「JetBrainsMono」をダウンロードします。
2. ダウンロードしたファイルを展開し、使う`.ttf`ファイルを右クリックして「インストール」を選びます。
3. Windows Terminalを開き直し、「設定 → Ubuntu → 外観」でフォントを「JetBrainsMono Nerd Font」または「JetBrainsMono Nerd Font Mono」にします。

これは画面に表示する記号を整える設定です。後回しにしても、コマンドやショートカットは使えます。

これでWindows側の導入は完了です。[動作を確認する](#動作を確認する)へ進んでください。

## macOSの導入手順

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

必要なツールに加えて、表示用フォントとHammerspoonがインストールされます。Hammerspoonは、ターミナルでCmdキーを使うショートカットを有効にするためのアプリです。

既に`~/dotfiles`がある場合は、`git clone`の代わりに次を実行します。

```bash
cd ~/dotfiles
git pull
bash scripts/bootstrap.sh --packages
```

### 4. 設定を反映する

既に自分でZshやHammerspoonを設定している場合は、[既存設定のバックアップ](#既存設定をバックアップしたい)を先に行ってください。

```bash
cd ~/dotfiles
bash scripts/bootstrap.sh --preview
bash scripts/bootstrap.sh --apply
chsh -s /bin/zsh
exec zsh -l
```

`--preview`で変更内容を表示し、`--apply`で反映します。`chsh`ではMacのログインパスワードを求められる場合があります。既にZshを使っているという表示は問題ありません。

上書き確認が出たら、[上書き確認が出た](#上書き確認が出た)を参照してください。

### 5. フォントとOptionキーを設定する

ターミナルの「設定 → プロファイル」で、使用するプロファイルを選びます。

1. 「テキスト」で、フォントを「JetBrainsMono Nerd Font」または「JetBrainsMono Nerd Font Mono」にします。
2. 「キーボード」で「Optionキーをメタキーとして使用」を有効にします。

これで、HerdrのAltショートカットをMacのOptionキーで操作できます。

### 6. Cmdキーのショートカットを有効にする

1. 「アプリケーション」からHammerspoonを起動します。
2. 画面の案内に従い、「システム設定 → プライバシーとセキュリティ → アクセシビリティ」でHammerspoonを許可します。
3. メニューバーのHammerspoonアイコンから「Reload Config」を選びます。
4. 次回のログイン時にも有効にするため、Hammerspoonの設定で「Launch Hammerspoon at login」を有効にします。

次のキーが、ターミナルを操作している間だけ使えるようになります。

| キー | 操作 |
|---|---|
| Cmd+Shift+/ | 訪問したことのあるフォルダを検索して移動 |
| Cmd+Shift+B | Gitブランチを検索して切り替え |

これでMac側の導入は完了です。

## 動作を確認する

**実行する場所：WindowsではUbuntuのタブ、Macではターミナル。**

まず、次を1行ずつ実行します。

```bash
codex --version
claude --version
cd ~/dotfiles
lg
```

最初の2つでバージョンが表示され、`lg`でLazygitが開けば、ツールとZsh設定を使えています。Lazygitは`q`で閉じます。

次に、フォルダの訪問履歴を作ってからHerdrを開きます。

```bash
cd ~
cd ~/dotfiles
h
```

Herdr内でコマンドを入力できる状態になったら、次を試してください。

| 確認すること | Windows | Mac |
|---|---|---|
| フォルダの検索画面が開く | Ctrl+Shift+/ | Cmd+Shift+/ |
| ブランチの検索画面が開く | Ctrl+Shift+B | Cmd+Shift+B |

候補を選んでEnterを押すと移動・切り替え、Escを押すとキャンセルします。ブランチ検索は、今いるフォルダがGit管理下にあるときに使えます。

この2つの検索は、**Zshでコマンドを入力できる状態**で使ってください。Codexやエディタを操作中は、別のシェルのペインへ移ってから使います。

CodexとClaude Codeは、初回に`codex`と`claude`でそれぞれ起動し、画面の案内に従ってログインしてください。片方を終了して入力待ちに戻ってから、もう片方を起動します。

## 普段の使い方

作業したいフォルダへ`cd`で移動して、`h`でHerdrを開きます。

| コマンド | 操作 |
|---|---|
| `h` | Herdrを起動 |
| `lg` | Lazygitを起動 |
| `y` | Yaziでフォルダを見る。終了後、そのフォルダへ移動 |
| `z 名前` | 訪問したことのあるフォルダへ移動 |
| `zi` | 訪問したことのあるフォルダを検索して移動 |
| `codex` / `claude` | AI CLIを起動 |

Herdrの操作は両OSで共通です。MacではAltをOptionに読み替えてください。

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

WSLからWindowsのフォルダを開くときは、`C:\`を`/mnt/c/`、`D:\`を`/mnt/d/`に読み替えます。例えば`C:\Users`なら次で移動できます。

```bash
cd /mnt/c/Users
```

## 設定を更新する

**実行する場所：WindowsではUbuntuのタブ、Macではターミナル。**

既に導入済みのPCでは、初回の手順をやり直す必要はありません。次を順に実行してください。

```bash
cd ~/dotfiles
git pull
bash scripts/bootstrap.sh --packages
bash scripts/bootstrap.sh --preview
bash scripts/bootstrap.sh --apply
```

Windowsでは、続けてショートカットも登録します。PowerShell 7をまだ入れていない場合は、[Windowsの手順1](#1-windows側のアプリを用意する)にあるPowerShell 7のインストールを先に済ませてください。

```bash
bash scripts/setup-windows-shortcuts.sh
```

Macでは、Hammerspoonのメニューから「Reload Config」を選びます。まだHammerspoonを設定していない場合は、[Macの手順6](#6-cmdキーのショートカットを有効にする)を先に行ってください。

最後に、両OSとも次を実行してZshの設定を読み直します。

```bash
exec zsh -l
```

Herdrを開いたまま更新した場合は、次も実行するとHerdr自身の設定が再読み込みされます。

```bash
herdr server reload-config
```

## 困ったとき

### 上書き確認が出た

次のように表示されることがあります。Herdrなどのアプリが設定を保存し直した場合にも出ます。

```text
.config/herdr/config.toml has changed since chezmoi last wrote it; action?
>
```

このリポジトリの設定にそろえるなら、`>`の後に次を入力してEnterを押します。

```text
overwrite
```

自分で変更した内容を残したい場合は、`diff`で差分を確認するか、`quit`で中断してください。確認はファイルごとに出ます。`all-overwrite`を選ぶと、残りの確認対象もまとめて上書きします。

### `lg: command not found`と表示される

Zshの設定を読み直します。

```bash
exec zsh -l
```

今度は`lazygit: command not found`と表示されたら、ツールのインストールが必要です。

```bash
cd ~/dotfiles
bash scripts/bootstrap.sh --packages
```

### `Install chezmoi first`と表示される

ツールを入れる前に設定を反映しようとしています。次の順で実行します。

```bash
cd ~/dotfiles
bash scripts/bootstrap.sh --packages
bash scripts/bootstrap.sh --apply
exec zsh -l
```

### Windowsで「PowerShell 7が必要」と表示される

**Windows側のPowerShell**を開き、次を実行します。

```powershell
winget install --id Microsoft.PowerShell --exact --source winget
```

完了したら、Ubuntuのタブへ戻って次を実行してください。

```bash
cd ~/dotfiles
bash scripts/setup-windows-shortcuts.sh
```

### Windows Terminalの設定ファイルが見つからない

Windows Terminalを一度起動し、「設定」を保存してから再実行してください。Preview版などを使っている場合は、[補足資料](docs/reference.md#windows-terminalの設定ファイルを指定する)の手順で設定ファイルを指定します。

### 検索ショートカットを押しても反応しない

まず、コマンドを入力できるシェルのペインを選んでください。その状態でF6を押すとフォルダ検索、F7を押すとブランチ検索が開きます。ノートPCではFnキーとの同時押しが必要な場合があります。

- F6 / F7では開く場合：Windowsは手順6の登録、MacはHammerspoonの起動・許可・Reload Configを確認します。
- F6 / F7でも開かない場合：`exec zsh -l`で設定を読み直します。

### `zi`に候補が出ない

`zi`は、これまでに訪問したフォルダを検索します。まず`cd`でいくつかのフォルダへ移動してから、もう一度試してください。

### 既存設定をバックアップしたい

設定を反映する前に、UbuntuまたはMacのターミナルで次を実行してください。バックアップ先のパスが最後に表示されます。

```bash
backup_dir="$HOME/dotfiles-backup-$(date +%Y%m%d-%H%M%S)"
mkdir -p "$backup_dir"
for item in .zshrc .zprofile .config/herdr .config/starship.toml .config/lazygit .config/yazi .config/zsh .hammerspoon; do
  if [ -e "$HOME/$item" ]; then
    mkdir -p "$backup_dir/$(dirname "$item")"
    cp -R "$HOME/$item" "$backup_dir/$item"
  fi
done
printf 'バックアップ先: %s\n' "$backup_dir"
```

自分で追加する設定は`~/.zshrc.local`、ログイン時の追加設定は`~/.zprofile.local`に書けます。この2つは更新で上書きしません。既存のHammerspoon設定がある場合は、上書き前にバックアップし、このリポジトリの内容と統合してください。

仕組みや管理対象、検証結果、参照した公式資料は[補足資料](docs/reference.md)にまとめています。
