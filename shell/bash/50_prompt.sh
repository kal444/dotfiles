function __set_prompt_command() {
  local  reset='\[\e[0m\]'
  local  black='\[\e[0;30m\]'
  local    red='\[\e[0;31m\]'
  local  green='\[\e[0;32m\]'
  local yellow='\[\e[0;33m\]'
  local   blue='\[\e[0;34m\]'
  local purple='\[\e[0;35m\]'
  local   cyan='\[\e[0;36m\]'
  local  white='\[\e[0;37m\]'

  local userhost="${yellow}\u${red}@${yellow}\h"
  local workdir="${cyan}\w"
  local gitstat='$(__git_ps1 " (%s)")'
  local time="${cyan}\t"
  local status='(${__ps1_status})'

  if [[ "$DISABLE_GIT_PROMPT" != "1" ]]; then
    PS1="${red}[${userhost} ${workdir}${red}]${blue}${gitstat}\n${red}[${time}${red}]${blue}${status} ${red}\\$ ${reset}"
  else
    PS1="${red}[${userhost} ${workdir}${red}]\n${red}[${time}${red}]${blue}${status} ${red}\\$ ${reset}"
  fi
}
__set_prompt_command
unset -f __set_prompt_command

# Save the last exit code for the prompt, as zsh's %? shows it. It has to be
# the first thing PROMPT_COMMAND runs, and PS1 can't use $? directly because
# $(__git_ps1) resets it first.
case "$PROMPT_COMMAND" in
  __ps1_status=*) ;;
  *) PROMPT_COMMAND="__ps1_status=\$?${PROMPT_COMMAND:+; $PROMPT_COMMAND}" ;;
esac
