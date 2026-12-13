# Load __git_ps1 for the prompt. Prefer the copy that ships with the
# installed git, so it matches the git version; fall back to the vendored one.
if [[ "$DISABLE_GIT_PROMPT" != "1" ]]; then
  for __git_prompt in \
    ${HOMEBREW_PREFIX:+$HOMEBREW_PREFIX/etc/bash_completion.d/git-prompt.sh} \
    /Library/Developer/CommandLineTools/usr/share/git-core/git-prompt.sh \
    /Applications/Xcode.app/Contents/Developer/usr/share/git-core/git-prompt.sh \
    /mingw64/share/git/completion/git-prompt.sh \
    /usr/share/git/completion/git-prompt.sh \
    /usr/share/git-core/contrib/completion/git-prompt.sh \
    /usr/lib/git-core/git-sh-prompt \
    $DOTFILES/thirdparty/git-prompt/git-prompt.sh
  do
    if [[ -r $__git_prompt ]]; then
      GIT_PS1_SHOWUNTRACKEDFILES=yes
      GIT_PS1_SHOWDIRTYSTATE=yes
      GIT_PS1_SHOWSTASHSTATE=yes
      GIT_PS1_SHOWUPSTREAM=verbose
      source $__git_prompt
      break
    fi
  done
  unset __git_prompt
fi
