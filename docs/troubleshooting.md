# 困ったとき

[概要](../README.md) / [使い方](usage.md) / [更新](update.md) / [困ったとき](troubleshooting.md)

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

### Ubuntuを開いても`z: command not found`と表示される

Ubuntuの既定シェルがBashのままの可能性があります。Ubuntuのタブで次を実行してください。

```bash
chsh -s /usr/bin/zsh
exec zsh -l
```

最初のコマンドで、次回以降に起動するシェルを変更します。2つ目で、今のタブもZshに切り替えます。

`command -v zoxide`でも見つからない場合は、ツールのインストールが必要です。

```bash
cd ~/dotfiles
bash scripts/bootstrap.sh --packages
```

### Herdr内だけで`lg`や`zi`が使えない

以前開いたBashのペインが残っている可能性があります。設定を更新して`herdr server reload-config`を実行した後、新しいタブまたはペインを開いてください。この設定では、Herdrは明示的にZshを起動します。

新しいペインで`lg`と`zi`を試してください。現在のシェルは`echo $ZSH_VERSION`で確認できます。Zshならバージョン番号が表示されます。

### `Install chezmoi first`と表示される

ツールを入れる前に設定を反映しようとしています。次の順で実行します。

```bash
cd ~/dotfiles
bash scripts/bootstrap.sh --packages
bash scripts/bootstrap.sh --apply
exec zsh -l
```

### 検索ショートカットを押しても反応しない

まず、コマンドを入力できるシェルのペインを選んでください。その状態でF6を押すとフォルダ検索、F7を押すとブランチ検索が開きます。ノートPCではFnキーとの同時押しが必要な場合があります。

- F6 / F7では開く場合：検索機能は読み込めています。指定の修飾キーがHerdrに届いていない可能性があります。Herdrのキー一覧（Ctrl+Bを押してから`?`）で登録を確認してください。
- F6 / F7でも開かない場合：Herdr内で`exec zsh -l`を実行して設定を読み直します。Herdr外では検索キーを登録していません。

### 以前のキー登録を取り消す

以前のREADMEに従ってWindows TerminalやHammerspoonへキーを登録した場合だけ、次を実行してください。新しく導入するPCには不要です。

**実行する場所：WindowsではUbuntuのタブ、Macではターミナル。**

```bash
cd ~/dotfiles
bash scripts/remove-legacy-shortcuts.sh
```

Windowsでは、以前このリポジトリが追加した2つのキー登録だけを削除します。変更前の設定はバックアップします。元からあったキーを以前の登録で上書きしていた場合、その復元には以前作成された`settings.json.backup-日時`を使ってください。

Macでは、以前配布したHammerspoon設定と内容が完全に一致する場合だけ、バックアップして無効にします。その後、Hammerspoonで「Reload Config」を選ぶか、Hammerspoonを終了してください。自分で編集していた場合は自動変更せず、その旨を表示します。

### `zi`に候補が出ない

`zi`は、これまでに訪問したフォルダを検索します。まず`cd`でいくつかのフォルダへ移動してから、もう一度試してください。

### 既存設定をバックアップしたい

設定を反映する前に、UbuntuまたはMacのターミナルで次を実行してください。バックアップ先のパスが最後に表示されます。

```bash
backup_dir="$HOME/dotfiles-backup-$(date +%Y%m%d-%H%M%S)"
mkdir -p "$backup_dir"
for item in .zshrc .zprofile .config/herdr .config/starship.toml .config/lazygit .config/yazi .config/zsh .codex/AGENTS.md; do
  if [ -e "$HOME/$item" ]; then
    mkdir -p "$backup_dir/$(dirname "$item")"
    cp -R "$HOME/$item" "$backup_dir/$item"
  fi
done
printf 'バックアップ先: %s\n' "$backup_dir"
```

自分で追加する設定は`~/.zshrc.local`、ログイン時の追加設定は`~/.zprofile.local`に書けます。この2つは更新で上書きしません。

仕組みや管理対象、検証結果、参照した公式資料は[補足資料](reference.md)にまとめています。
