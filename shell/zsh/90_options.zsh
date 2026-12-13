# pushd directory size
DIRSTACKSIZE=100

# change directories
setopt auto_cd # type directory name to cd to it
setopt auto_pushd # cd does a pushd
setopt cdable_vars # type cd username/blah to do cd ~username/blah
setopt pushd_ignore_dups
setopt pushd_to_home # just pushd with no arg behaves like cd with no arg
# expansion and globbing
setopt no_case_glob # case insensitive globbing
setopt extended_glob # adds ~/^/# to file glob patterns - this can get crazy
setopt numeric_glob_sort # sort filenames numerically where it makes sense
# input/output
setopt no_clobber # don't overwrite file automatically
setopt append_create # but allow append to create the file
setopt correct # correct commands
CORRECT_IGNORE='_*' # but never to a completion function, e.g. cvs to _cvs
setopt no_correct_all # don't offer to correct arguments (filenames, branch names)
setopt no_ignore_eof # allow me to end shell with ^D
setopt print_exit_value # print non-zero exit values
setopt no_rm_star_silent # safer rm * or rm path/*
# job control
setopt long_list_jobs # use long format
# zle
setopt no_beep # don't want beeps!

# key bindings
# use vi style zle keys
bindkey -v

# list key maps in order of emacs vicmd viins like in the man page
bind2maps             viins -- 'jj' vi-cmd-mode

bind2maps             viins -- "^a" vi-beginning-of-line
bind2maps             viins -- "^e" vi-end-of-line

bind2maps emacs vicmd viins -- "^u" kill-whole-line
bind2maps emacs vicmd viins -- "^k" kill-line

bind2maps emacs vicmd viins -- "^p" history-search-backward
bind2maps emacs vicmd viins -- "^n" history-search-forward

# allow deleting past vi insert mode start point
bind2maps             viins -- '^?' backward-delete-char

bind2maps emacs       viins -- ' ' magic-space

bind2maps emacs       viins -- '^[[Z' reverse-menu-complete

bind2maps emacs vicmd viins -- '^of' jump-after-first-word
bind2maps emacs vicmd viins -- '^oh' run-help
bind2maps emacs vicmd viins -- '^os' sudo-command-line

bind2maps emacs vicmd viins -- '^ot' words-from-tmux-pane
bind2maps emacs vicmd viins -- '^o^t' words-from-tmux-pane-anywhere
