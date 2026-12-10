# 設定を更新する

[概要](../README.md) / [使い方](usage.md) / [更新](update.md) / [困ったとき](troubleshooting.md)

**実行する場所：WindowsではUbuntuのタブ、Macではターミナル。**

既に導入済みのPCでは、初回の手順をやり直す必要はありません。次を順に実行してください。

`--preview`では個人用の`~/.codex/AGENTS.md`も確認できます。既存の指示がある場合は、[AGENTS.mdの反映手順](agents.md#反映する)に従って先に統合してください。

```bash
cd ~/dotfiles
git pull
bash scripts/bootstrap.sh --packages
bash scripts/bootstrap.sh --preview
bash scripts/bootstrap.sh --apply
```

Windows側のショートカット登録やHammerspoonの設定は不要です。以前の版でそれらを登録した場合は、次の[以前のキー登録を取り消す](troubleshooting.md#以前のキー登録を取り消す)も行ってください。

最後に、両OSとも次を実行してZshの設定を読み直します。

```bash
exec zsh -l
```

Herdrを開いたまま更新した場合は、次も実行するとHerdr自身の設定が再読み込みされます。

```bash
herdr server reload-config
```

Herdrのシェル設定を変更したときは、再読み込み後に新しいタブまたはペインを開いてください。既に開いているBashのペインは自動ではZshに変わりません。そのペインをそのまま使う場合は`exec /usr/bin/zsh -l`（Macは`exec /bin/zsh -l`）で切り替えます。作業中のプロセスがある場合は、先にその作業を終えてください。
