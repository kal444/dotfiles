# enable online help
# use the help files for the running zsh: Homebrew's, then the system's
for _helpdir in ${HOMEBREW_PREFIX:+$HOMEBREW_PREFIX/share/zsh/help} /usr/share/zsh/$ZSH_VERSION/help /usr/share/zsh/help /usr/local/share/zsh/help; do
  if [[ -d $_helpdir ]]; then
    export HELPDIR=$_helpdir
    break
  fi
done
unset _helpdir

[[ -e ${aliases[run-help]} ]] && unalias run-help
autoload -U run-help
autoload run-help-git
