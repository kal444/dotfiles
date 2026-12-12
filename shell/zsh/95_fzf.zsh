# fzf key bindings and completion
#   Ctrl-R  search command history
#   Ctrl-T  insert a file path from under the current directory
#   Alt-C   cd into a directory under the current directory
#   **<Tab> fuzzy completion, e.g. vim **<Tab>
# loaded after 50_completion.zsh (compinit) and 90_options.zsh (bindkey -v),
# so Tab is bound in the vi insert keymap
# https://github.com/junegunn/fzf
if [[ "$DISABLE_FZF" != "1" ]] && has_command fzf; then
  source <(fzf --zsh)
fi
