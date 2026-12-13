# define shared aliases for
# both bash and zsh
#

if ls --version >/dev/null 2>&1; then
  # echo "has GNU ls"
  alias ls='command ls --color=auto -h -Fb --group-directories-first'
elif has_command gls; then
  # echo "has GNU ls as gls"
  alias ls='command gls --color=auto -h -Fb --group-directories-first'
else
  # echo "probably has BSD ls"
  alias ls='command ls -h -Fb'
fi

# humanize file sizes
alias du='du -hx'
alias df='df -h'
alias la='ls -A'
alias ll='ls -l'
alias lla='ll -A'
alias tree='tree -h -Fx --dirsfirst'

# allow sudo on aliases
alias sudo='sudo '

# week number
alias week='date +%V'

# command overrides
alias grep='grep -E --color=auto'
has_command less && alias more='less'
has_command vim && alias vi='vim'

alias irb='irb --readline -r irb/completion --prompt simple'

# apt
alias aptc='apt-cache'
alias aptg='apt-get'
alias dpkgq='dpkg-query'

# docker
has_command podman && alias docker='podman'
has_command podman-compose && alias docker-compose='podman-compose'
alias d='docker'
alias db='docker build .'
alias dcomp='docker-compose'
alias drun='docker run -i -t --rm'
alias drmut='docker rmi $(docker images -q -f dangling=true)'

# public IP address
alias myip='dig +short myip.opendns.com @resolver1.opendns.com'

# URL-encode strings
alias urlencode='python3 -c "import sys; import urllib.parse; print(urllib.parse.quote_plus(sys.argv[1]));"'

# Canonical hex dump; some systems have this symlinked
has_command hd || alias hd="hexdump -C"

# Intuitive map alias
# For example, to list all directories that contain a certain file:
# find . -name .gitattributes | map dirname
alias map="xargs -n1"

# Ring the terminal bell, and put a badge on Terminal.app’s Dock icon
# (useful when executing time-consuming commands)
alias bell="tput bel"

alias dls='cd $HOME/Downloads'
alias doc='cd $HOME/Documents'
alias path='echo $PATH | tr ":" "\n"'

if [[ "$OSTYPE" == "darwin"* ]]; then

  # install macOS updates, then everything upall covers (brew, uv tools, npm)
  alias macupdate='sudo softwareupdate -i -r -R; upall'

fi

alias cls="clear"

# upgrade Homebrew packages, the llm and datasette tools from uv, and global npm
# packages, then list the npm ones
alias upall='brew upgrade && uv tool upgrade llm datasette && npm upgrade -g && npm ls -g'
