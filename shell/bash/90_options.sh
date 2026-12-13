# shell options
set -o noclobber

shopt -s cdspell
shopt -s checkhash
shopt -s checkwinsize
shopt -s no_empty_cmd_completion
shopt -s nocaseglob

# bash 4+ only (macOS /bin/bash is 3.2; Homebrew bash, Git Bash and Linux are 5.x)
if (( BASH_VERSINFO[0] >= 4 )); then
  shopt -s autocd # type directory name to cd to it
  shopt -s checkjobs # warn about running jobs before exiting
  shopt -s dirspell # fix typos in directory names during completion
  shopt -s globstar # ** matches files and directories recursively
fi

# vi mode is set in ~/.inputrc (set editing-mode vi), which also covers other
# readline programs
