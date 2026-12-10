# Herdr dispatches its custom actions to this shell through F6 / F7.
# Register the shell helpers only in Herdr panes, never in ordinary terminals.
[[ -n ${HERDR_PANE_ID:-} ]] || return 0

function dotfiles-git-checkout() {
  if [[ $(command git rev-parse --is-inside-work-tree 2>/dev/null) != true ]]; then
    print -u2 -- 'Branch search: this directory is not inside a Git working tree.'
    return 1
  fi
  if ! (( $+commands[fzf] )); then
    print -u2 -- 'Branch search requires fzf. Run bootstrap.sh --packages.'
    return 1
  fi

  local refs selection ref symbolic
  refs="$(command git for-each-ref --sort=-committerdate \
    --format='%(refname)%09%(symref)' refs/heads refs/remotes)" || return
  if [[ -z $refs ]]; then
    print -u2 -- 'Branch search: no branches yet. Create the first commit first.'
    return 1
  fi

  selection="$(
    while IFS=$'\t' read -r ref symbolic; do
      [[ -n $symbolic ]] && continue
      case "$ref" in
        refs/heads/*) printf '%s\t%s\tlocal\n' "$ref" "${ref#refs/heads/}" ;;
        refs/remotes/*) printf '%s\t%s\tremote\n' "$ref" "${ref#refs/remotes/}" ;;
      esac
    done <<< "$refs" | command fzf --no-multi --no-sort --delimiter=$'\t' \
      --with-nth=2,3 --height=80% --layout=reverse --border \
      --prompt='checkout> ' --header='Enter: checkout / Esc: cancel' \
      --preview='git log --oneline --color=always -12 {1} --'
  )" || return 0
  [[ -z $selection ]] && return 0
  ref="${selection%%$'\t'*}"
  command git show-ref --verify --quiet "$ref" || return 1
  case "$ref" in
    refs/heads/*) command git checkout --no-guess "${ref#refs/heads/}" -- ;;
    refs/remotes/*) command git checkout --track "$ref" ;;
    *) return 1 ;;
  esac
}

function _dotfiles_zi_widget() {
  zle -I
  if (( $+functions[zi] )); then
    zi
  else
    print -u2 -- 'Directory search requires zoxide and fzf. Run bootstrap.sh --packages.'
  fi
  zle reset-prompt
}

function _dotfiles_branch_widget() {
  zle -I
  dotfiles-git-checkout
  zle reset-prompt
}

zle -N dotfiles-zi _dotfiles_zi_widget
zle -N dotfiles-branch _dotfiles_branch_widget
bindkey -M emacs $'\e[17~' dotfiles-zi
bindkey -M emacs $'\e[18~' dotfiles-branch
bindkey -M viins $'\e[17~' dotfiles-zi
bindkey -M viins $'\e[18~' dotfiles-branch
