# Input colors are provided by Zsh, independently of the Starship prompt.
typeset -gA ZSH_HIGHLIGHT_STYLES
ZSH_HIGHLIGHT_STYLES[default]='fg=#dcdfe4'
ZSH_HIGHLIGHT_STYLES[unknown-token]='fg=#e06c75'
ZSH_HIGHLIGHT_STYLES[reserved-word]='fg=#61afef'
ZSH_HIGHLIGHT_STYLES[alias]='fg=#98c379'
ZSH_HIGHLIGHT_STYLES[suffix-alias]='fg=#98c379'
ZSH_HIGHLIGHT_STYLES[global-alias]='fg=#98c379'
ZSH_HIGHLIGHT_STYLES[builtin]='fg=#98c379'
ZSH_HIGHLIGHT_STYLES[function]='fg=#98c379'
ZSH_HIGHLIGHT_STYLES[command]='fg=#98c379'
ZSH_HIGHLIGHT_STYLES[hashed-command]='fg=#98c379'
ZSH_HIGHLIGHT_STYLES[precommand]='fg=#98c379'
ZSH_HIGHLIGHT_STYLES[single-hyphen-option]='fg=#61afef'
ZSH_HIGHLIGHT_STYLES[double-hyphen-option]='fg=#61afef'
ZSH_HIGHLIGHT_STYLES[single-quoted-argument]='fg=#e5c07b'
ZSH_HIGHLIGHT_STYLES[double-quoted-argument]='fg=#e5c07b'
ZSH_HIGHLIGHT_STYLES[dollar-quoted-argument]='fg=#e5c07b'
ZSH_HIGHLIGHT_STYLES[single-quoted-argument-unclosed]='fg=#e5c07b'
ZSH_HIGHLIGHT_STYLES[double-quoted-argument-unclosed]='fg=#e5c07b'
ZSH_HIGHLIGHT_STYLES[dollar-quoted-argument-unclosed]='fg=#e5c07b'
ZSH_HIGHLIGHT_STYLES[dollar-double-quoted-argument]='fg=#e5c07b'
ZSH_HIGHLIGHT_STYLES[back-double-quoted-argument]='fg=#e5c07b'
ZSH_HIGHLIGHT_STYLES[back-dollar-quoted-argument]='fg=#e5c07b'
ZSH_HIGHLIGHT_STYLES[path]='fg=#dcdfe4'
ZSH_HIGHLIGHT_STYLES[path_prefix]='fg=#dcdfe4'
ZSH_HIGHLIGHT_STYLES[comment]='fg=#7f848e'

for _dotfiles_highlighting_plugin in \
  "${HOMEBREW_PREFIX:-/nonexistent}/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh" \
  /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh; do
  if [[ -r "$_dotfiles_highlighting_plugin" ]]; then
    source "$_dotfiles_highlighting_plugin"
    break
  fi
done
unset _dotfiles_highlighting_plugin
