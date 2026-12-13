# history variables
HISTFILE=${ZDOTDIR:-${HOME}}/.zsh_history
HISTSIZE=100000
SAVEHIST=100000

# history options
setopt extended_history # adds more timing info to history file
setopt hist_expire_dups_first # don't want dups
setopt hist_find_no_dups # don't want dups
setopt hist_ignore_all_dups # don't want dups
setopt hist_ignore_dups # don't want dups
setopt hist_ignore_space # space prefix will not save in history
setopt hist_no_store # history command itself is not saved
setopt hist_reduce_blanks # remove extra spaces
setopt hist_save_no_dups # don't want dups
setopt hist_verify # history expansion will show the line - before running it
setopt inc_append_history # periodically add to history
setopt no_share_history # do not imports commands from saved history file (e.g. another session?)

# history keys
# Up/down search history by everything typed so far, like bash's
# history-search-backward in link/inputrc. Bound in both vi keymaps: a plain
# bindkey here would go to the emacs keymap, since bindkey -v runs later.
autoload -U up-line-or-beginning-search down-line-or-beginning-search
zle -N up-line-or-beginning-search
zle -N down-line-or-beginning-search
for __km in viins vicmd; do
  bindkey -M $__km '^[[A' up-line-or-beginning-search
  bindkey -M $__km '^[[B' down-line-or-beginning-search
done
unset __km
# remove the ESC-/ binding as it interferes with vi search
bindkey -r "^[/"
