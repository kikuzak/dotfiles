#!/usr/bin/env bash
set -euo pipefail

repo_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
if ! command -v wslpath >/dev/null 2>&1; then
  printf 'このコマンドはWindowsのUbuntu（WSL）で実行してください。\n' >&2
  exit 1
fi

if command -v pwsh.exe >/dev/null 2>&1; then
  powershell_bin="$(command -v pwsh.exe)"
elif [[ -x '/mnt/c/Program Files/PowerShell/7/pwsh.exe' ]]; then
  powershell_bin='/mnt/c/Program Files/PowerShell/7/pwsh.exe'
else
  printf 'Windows側にPowerShell 7が必要です。\nWindowsのPowerShellで次を実行し、完了後にこのコマンドを再実行してください。\n\n  winget install --id Microsoft.PowerShell --exact --source winget\n' >&2
  exit 1
fi

printf 'Windows Terminalに検索用の2つのショートカットを登録します。\n変更前の設定は自動でバックアップします。\n'
"$powershell_bin" -NoProfile -File "$(wslpath -w "$repo_dir/windows/install-shortcuts.ps1")" "$@"
