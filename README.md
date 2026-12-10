# dotfiles

macOSとWindows（WSL）で使う、個人の開発環境とAIエージェントの設定をまとめたリポジトリです。chezmoiで各PCに設定を反映し、Homebrewで必要なツールをそろえます。

## 管理するもの

| 分野 | 主な内容 |
|---|---|
| シェル・表示 | Zsh、Starship、入力の色分け |
| 作業ツール | Herdr、Lazygit、Yazi、fzf、zoxideなど |
| 開発・AI | mise、Codex CLI、Claude Code |
| 個人の作業方針 | Codex共通のAGENTS.md |

プロジェクトの保存先は自由です。設定を共有するために、作業フォルダを特定のパスへそろえる必要はありません。

## ガイド

導入コマンドや具体的な操作は、以下の各ファイルを参照してください。

| やりたいこと | 参照先 |
|---|---|
| Windows / WSLに導入する | [Windowsの導入手順](docs/setup/windows.md) |
| macOSに導入する | [macOSの導入手順](docs/setup/macos.md) |
| 導入後の動作を確認する | [動作確認](docs/setup/verify.md) |
| 普段のコマンドやキーを調べる | [使い方](docs/usage.md) |
| 既存の設定を更新する | [更新手順](docs/update.md) |
| エラーや設定の不一致を調べる | [トラブル対応](docs/troubleshooting.md) |
| 個人用AGENTS.mdを編集・反映する | [個人の作業方針](docs/agents.md) |
| 設定の配置先や仕組みを調べる | [設定の補足資料](docs/reference.md) |

## ファイル構成

| 場所 | 内容 |
|---|---|
| `home/` | ホームディレクトリへ配置する設定。個人用AGENTS.mdもここで管理 |
| `Brewfile` | インストールするツールの一覧 |
| `scripts/` | 設定の反映・復旧・検証に使うスクリプト |
| `windows/` | Windows側の設定例と、以前の設定を戻すためのスクリプト |
| `docs/` | 導入・使い方・更新・トラブル対応のガイド |
