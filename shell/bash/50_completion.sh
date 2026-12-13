# Add tab completion for many Bash commands
# HOMEBREW_PREFIX is set by shell/40_brew.sh when Homebrew is installed
if [ -n "$HOMEBREW_PREFIX" ] && [ -r "$HOMEBREW_PREFIX/etc/profile.d/bash_completion.sh" ]; then
  # bash-completion@2 (needs bash 4.2+)
  source "$HOMEBREW_PREFIX/etc/profile.d/bash_completion.sh";
elif [ -n "$HOMEBREW_PREFIX" ] && [ -r "$HOMEBREW_PREFIX/etc/bash_completion" ]; then
  # bash-completion v1
  source "$HOMEBREW_PREFIX/etc/bash_completion";
elif [ -r /usr/share/bash-completion/bash_completion ]; then
  source /usr/share/bash-completion/bash_completion;
elif [ -r /etc/bash_completion ]; then
  source /etc/bash_completion;
fi;

# Git completion. Prefer the copy that ships with the installed git, so it
# matches the git version; fall back to the vendored one.
for __git_comp in \
  ${HOMEBREW_PREFIX:+$HOMEBREW_PREFIX/etc/bash_completion.d/git-completion.bash} \
  /Library/Developer/CommandLineTools/usr/share/git-core/git-completion.bash \
  /Applications/Xcode.app/Contents/Developer/usr/share/git-core/git-completion.bash \
  /mingw64/share/git/completion/git-completion.bash \
  /usr/share/bash-completion/completions/git \
  $DOTFILES/thirdparty/git-completion.bash
do
  if [ -r "$__git_comp" ]; then
    source "$__git_comp"
    break
  fi
done
unset __git_comp

# Complete the server name for bin/mount-shares and bin/umount-shares.
# Set MOUNT_SHARES_HOSTS (space-separated) to change the list.
function _mount_shares() {
  (( COMP_CWORD == 1 )) || return
  COMPREPLY=($(compgen -W "${MOUNT_SHARES_HOSTS:-berunda sharabha}" -- "${COMP_WORDS[COMP_CWORD]}"))
}
complete -F _mount_shares mount-shares umount-shares
