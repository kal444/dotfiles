# History settings

# append history
shopt -s histappend
# Allow use to re-edit a faild history substitution.
shopt -s histreedit
# History expansions will be verified before execution.
shopt -s histverify

# Entries beginning with space aren't added into history, and duplicate
# entries will be erased (leaving the most recent entry).
HISTCONTROL="ignorespace:erasedups"
# Give history timestamps.
HISTTIMEFORMAT="[%F %T] "
# Save a multi-line command as one history entry.
shopt -s cmdhist
# Lots o' history.
HISTSIZE=100000
HISTFILESIZE=$HISTSIZE
HISTFILE=~/.bash_history

# Write each command to the history file as soon as it runs,
# so a crashed or killed terminal doesn't lose the session's history.
case "$PROMPT_COMMAND" in
  *"history -a"*) ;;
  *) PROMPT_COMMAND="history -a${PROMPT_COMMAND:+; $PROMPT_COMMAND}" ;;
esac
