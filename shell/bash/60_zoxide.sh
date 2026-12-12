# zoxide: jump to frequently used directories
#   z foo      cd to the best match for foo
#   zi foo     pick from matches with fzf
# loaded after 50_completion.sh so its completion isn't overridden
# https://github.com/ajeetdsouza/zoxide
if [[ "$DISABLE_ZOXIDE" != "1" ]] && has_command zoxide; then
  eval "$(zoxide init bash)"
fi
