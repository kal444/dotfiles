# fzf key bindings and completion
#   Ctrl-R  search command history
#   Ctrl-T  insert a file path from under the current directory
#   Alt-C   cd into a directory under the current directory
#   **<Tab> fuzzy completion, e.g. vim **<Tab>
# loaded after 50_completion.sh so bash-completion doesn't override fzf's completions
# https://github.com/junegunn/fzf
if [[ "$DISABLE_FZF" != "1" ]] && has_command fzf; then
  eval "$(fzf --bash)"
fi
