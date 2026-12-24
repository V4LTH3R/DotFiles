set -U fish_greeting ""

# AUTOCOMPLETE AND HIGHLIGHT COLORS ###
set fish_color_normal brcyan
set fish_color_autosuggestion '#7d7d7d'
set fish_color_command brcyan
set fish_color_error '#ff6c6b'
set fish_color_param brcyan

# KEYWORDS
alias  ccf='cc -Wall -Wextra -Werror'
alias Am1n3="docker start Am1n3 >/dev/null && docker exec -it Am1n3 su -"


# GIT
alias addup='git add -u'
alias addall='git add .'
alias branch='git branch'
alias checkout='git checkout'
alias clone='git clone'
alias commit='git commit -m'
alias fetch='git fetch'
alias pull='git pull origin'
alias push='git push origin'
alias tag='git tag'
alias newtag='git tag -a'

# /Function/code.fish
function code --wraps='flatpak run com.visualstudio.code' --description 'alias code flatpak run com.visualstudio.code'
  flatpak run com.visualstudio.code $argv;
end

