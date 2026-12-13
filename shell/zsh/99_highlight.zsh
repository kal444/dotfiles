# zsh-autosuggestions and zsh-syntax-highlighting, installed with brew or the
# distro package (Debian/Ubuntu/Fedora: /usr/share/<name>, Arch:
# /usr/share/zsh/plugins/<name>). Skipped quietly when not installed.
# zsh-syntax-highlighting has to be sourced last.

if [[ "$DISABLE_ZSH_AUTO_SUGGESTION" != 1 ]]; then
  for __plugin in \
    ${HOMEBREW_PREFIX:+$HOMEBREW_PREFIX/share/zsh-autosuggestions/zsh-autosuggestions.zsh} \
    /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh \
    /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
  do
    if [[ -r $__plugin ]]; then
      source $__plugin
      ZSH_AUTOSUGGEST_BUFFER_MAX_SIZE=20
      ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=8' # zsh has no color named gray; 8 is bright black
      break
    fi
  done
fi

if [[ "$DISABLE_ZSH_SYNTAX_HIGHLIGHT" != 1 ]]; then
  for __plugin in \
    ${HOMEBREW_PREFIX:+$HOMEBREW_PREFIX/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh} \
    /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh \
    /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
  do
    if [[ -r $__plugin ]]; then
      source $__plugin
      ZSH_HIGHLIGHT_HIGHLIGHTERS=(main brackets pattern cursor)
      ZSH_HIGHLIGHT_STYLES[cursor]='bg=blue'
      break
    fi
  done
fi
unset __plugin
