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
  local gitstat='${__ps1_git}'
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

# Save the last exit code and the git status for the prompt. Saving $? has to
# be the first thing PROMPT_COMMAND runs. The git status is set here rather
# than with $(__git_ps1) inside PS1, because Git Bash's bash fails to parse a
# $(...) in PS1 that a newline follows.
case "$PROMPT_COMMAND" in
  __ps1_status=*) ;;
  *) PROMPT_COMMAND="__ps1_status=\$?; __ps1_set_git${PROMPT_COMMAND:+; $PROMPT_COMMAND}" ;;
esac
function __ps1_set_git() {
  __ps1_git=
  if [[ "$DISABLE_GIT_PROMPT" != "1" ]] && declare -F __git_ps1 >/dev/null; then
    __ps1_git=$(__git_ps1 " (%s)")
  fi
}
