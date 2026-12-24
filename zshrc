# # --- History Settings ---
HISTFILE=~/.zsh_history
HISTSIZE=50000
SAVEHIST=50000
setopt APPEND_HISTORY          # Append to history instead of overwriting
setopt SHARE_HISTORY           # Share history across open terminal tabs
setopt HIST_IGNORE_DUPS        # Ignore consecutive duplicate commands
setopt HIST_IGNORE_SPACE       # Ignore commands starting with a space

# --- Navigation & Completion ---
setopt AUTO_CD                 # Type a folder name to cd into it automatically
autoload -Uz compinit && compinit
zstyle ':completion:*' menu select                     # Arrow-key menu for tab completion
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Z}'    # Case-insensitive tab completion

# --- Built-in Git Prompt (vcs_info) ---
autoload -Uz vcs_info
precmd() { vcs_info }
setopt PROMPT_SUBST

# Format the Git branch display
zstyle ':vcs_info:git:*' formats ' %F{yellow}(%b)%f'
zstyle ':vcs_info:*' enable git

# Prompt: directory + git branch + arrow
PROMPT='%F{cyan}%1~%f${vcs_info_msg_0_} %# '

# --- Ubuntu/Debian Color & System Aliases ---
alias ls='ls --color=auto'
alias grep='grep --color=auto'
alias ll='ls -lah'
alias update='sudo apt update && sudo apt upgrade -y'
alias zshconfig='${EDITOR:-nano} ~/.zshrc'
alias reload='source ~/.zshrc'

# --- Git Shortcuts ---
alias gs='git status -sb'
alias ga='git add'
alias gaa='git add --all'
alias gc='git commit -m'
alias gp='git push'
alias gl='git pull'
alias gd='git diff'
alias gco='git checkout'
alias gb='git branch'
alias glog='git log --oneline --graph --decorate'

# --- Plugins (Installed via apt) ---
if [ -f /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh ]; then
    source /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh
fi

# Note: Syntax highlighting must always be sourced at the very end of ~/.zshrc
if [ -f /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]; then
    source /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
fi

