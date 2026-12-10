#!/usr/bin/env bash
set -euo pipefail

repo_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
case "$(uname -s)" in
  Darwin)
    legacy="$HOME/.hammerspoon/init.lua"
    if [[ ! -f "$legacy" ]]; then
      printf '以前のHammerspoon設定はありません。変更は不要です。\n'
      exit 0
    fi
    digest="$(shasum -a 256 "$legacy" | cut -d ' ' -f 1)"
    if [[ "$digest" != ae0feb17dde073be6389ef67768fbac6219f475b1c37c138033213bb5b092d09 ]]; then
      printf 'Hammerspoonの設定が編集されているため変更しませんでした。\ninit.lua内のdotfilesTerminalのキー登録を削除し、Reload Configしてください。\n'
      exit 0
    fi
    cp "$legacy" "$legacy.backup-$(date +%Y%m%d-%H%M%S)"
    printf '%s\n' '-- Previous dotfiles terminal-wide shortcuts have been removed.' > "$legacy"
    printf '以前のキー設定をバックアップして無効にしました。\nHammerspoonのメニューでReload Configするか、Hammerspoonを終了してください。\n'
    ;;
  Linux)
    command -v wslpath >/dev/null 2>&1 || {
      printf 'この復旧操作はmacOSまたはWindowsのWSLで実行してください。\n' >&2; exit 1;
    }
    if command -v pwsh.exe >/dev/null 2>&1; then
      powershell_bin="$(command -v pwsh.exe)"
    elif [[ -x '/mnt/c/Program Files/PowerShell/7/pwsh.exe' ]]; then
      powershell_bin='/mnt/c/Program Files/PowerShell/7/pwsh.exe'
    else
      printf '以前の登録に使ったPowerShell 7が見つかりません。\nWindows Terminalの設定でDirectory search (zi)とGit branch searchの割り当てを削除してください。\n' >&2
      exit 1
    fi
    "$powershell_bin" -NoProfile -File "$(wslpath -w "$repo_dir/windows/remove-legacy-shortcuts.ps1")" "$@"
    ;;
  *) printf 'この復旧操作はmacOSまたはWindowsのWSLで実行してください。\n' >&2; exit 1 ;;
esac
