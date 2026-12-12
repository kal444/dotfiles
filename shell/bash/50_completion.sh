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

if [ -e $DOTFILES/thirdparty/git-completion/git-completion.bash ]; then
  source $DOTFILES/thirdparty/git-completion/git-completion.bash
fi
