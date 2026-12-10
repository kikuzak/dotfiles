# 動作を確認する

[概要](../../README.md) / [Windows](windows.md) / [macOS](macos.md) / [動作確認](verify.md)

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
| ブランチの検索画面が開く | Ctrl+Shift+. | Cmd+Shift+. |
| Yaziが開く | Ctrl+Shift+Y | Cmd+Shift+Y |

この表のキーは、**Herdrに入力が届くターミナルでのみ使えます**。標準Terminal.appはCmdキーをシェルへ渡さないため、Macでは表のCmd版は使えません。指定されたキーはHerdrに登録していますが、この組み合わせで使うには、キーの再選定かターミナルの変更が必要です。WindowsのCtrl+Shiftも、ターミナルによってCtrlだけの入力と区別できない場合があります。OSやWindows Terminalへ追加のキー登録は行いません。

候補を選んでEnterを押すと移動・切り替え、Escを押すとキャンセルします。ブランチ検索は、今いるフォルダがGit管理下にあるときに使えます。

この2つの検索は、**Zshでコマンドを入力できる状態**で使ってください。Codexやエディタを操作中は、別のシェルのペインへ移ってから使います。

Herdrを使っていない通常のターミナルには、この2つの検索ショートカットを登録しません。

CodexとClaude Codeは、初回に`codex`と`claude`でそれぞれ起動し、画面の案内に従ってログインしてください。片方を終了して入力待ちに戻ってから、もう片方を起動します。
