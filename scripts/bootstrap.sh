#!/usr/bin/env bash
set -euo pipefail

repo_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
mode="${1:---preview}"
case "$mode" in
  --preview|--apply|--packages) ;;
  *) printf 'Usage: bash scripts/bootstrap.sh [--preview|--apply|--packages]\n' >&2; exit 2 ;;
esac
case "$(uname -s)" in
  Darwin|Linux) ;;
  *) printf 'Run inside macOS or WSL Linux, not Windows/Git Bash.\n' >&2; exit 1 ;;
esac

if ! command -v brew >/dev/null 2>&1; then
  for brew_bin in /opt/homebrew/bin/brew /home/linuxbrew/.linuxbrew/bin/brew /usr/local/bin/brew; do
    if [[ -x "$brew_bin" ]]; then
      eval "$("$brew_bin" shellenv)"
      break
    fi
  done
fi
if [[ "$mode" == --packages ]]; then
  command -v brew >/dev/null 2>&1 || {
    printf 'Install Homebrew first: https://brew.sh/\n' >&2; exit 1;
  }
  brew bundle --file="$repo_dir/Brewfile"
  exit
fi
command -v chezmoi >/dev/null 2>&1 || {
  printf 'Install chezmoi first: brew install chezmoi\n' >&2; exit 1;
}
if [[ "$mode" == --apply ]]; then
  chezmoi --source="$repo_dir" apply
else
  chezmoi --source="$repo_dir" diff
fi
