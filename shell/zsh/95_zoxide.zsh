# zoxide: jump to frequently used directories
#   z foo        cd to the best match for foo
#   zi foo       pick from matches with fzf
#   z foo<Space><Tab>  same picker, from completion
# loaded after 50_completion.zsh, since it needs compinit for its completion
# https://github.com/ajeetdsouza/zoxide
if [[ "$DISABLE_ZOXIDE" != "1" ]] && has_command zoxide; then
  eval "$(zoxide init zsh)"
fi
