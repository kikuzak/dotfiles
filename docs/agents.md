# 個人用AGENTS.md

[概要](../README.md)

Codexをどのプロジェクトで使うときにも読み込ませたい、個人共通の作業方針です。プロジェクト固有のルールとは分けて管理します。

## 保存場所

| リポジトリ内 | 設定の反映先 |
|---|---|
| `home/dot_codex/AGENTS.md` | `~/.codex/AGENTS.md` |

macOSとWSLのそれぞれのホームに配置します。Windowsネイティブ版のCodexで使う場合は、Windows側のCodexホームにも配置が必要です。このリポジトリの通常の適用対象はmacOSとWSLです。

## 記載している方針

- できるだけ簡潔な日本語で、実行する場所や完了条件まで説明する。
- 読み取りは自由に進め、編集・設定変更・commit・pushなどの書き込みは必ず事前確認する。
- コミットメッセージはConventional Commits形式で、件名を主に日本語にする。
- 依頼した範囲を勝手に広げず、指定したアプリ内の設定はその範囲で扱う。
- 固定のプロジェクトフォルダを必須にしない。
- 実機・模擬環境・未確認の区別を明示する。
- READMEは概要に絞り、詳しい手順は別の文書へ分ける。

具体的な内容は[AGENTS.md本体](../home/dot_codex/AGENTS.md)を編集してください。個人の方針に合わせて追加・修正していく前提の初版です。

## 反映する

既存の`~/.codex/AGENTS.md`に自分で書いた内容があれば、先にバックアップし、差分を確認して統合してください。

macOSではターミナル、WindowsではUbuntuのタブで次を実行します。

```bash
cd ~/dotfiles
bash scripts/bootstrap.sh --preview
bash scripts/bootstrap.sh --apply
```

反映後は、新しくCodexを起動して使います。Codexは起動時に指示を読み込むため、すでに開いているセッションには起動し直しが必要です。

`CODEX_HOME`を変更している場合は、そのフォルダが読み込み先になります。また、同じ場所に`AGENTS.override.md`があると、そちらが優先されます。意図した内容が反映されない場合は、この2点も確認してください。

このファイルはCodex向けです。Claude Code向けの共通指示ファイルは、今回の変更では作成していません。

配置先と読み込み順は[Codex公式のAGENTS.mdガイド](https://learn.chatgpt.com/docs/agent-configuration/agents-md)を参照してください。
