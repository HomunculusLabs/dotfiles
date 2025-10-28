#!/bin/zsh
# ~/.zshrc - Zsh configuration file

# ============================================================================
# Environment Variables
# ============================================================================

# Set default editor
export EDITOR="nvim"
export VISUAL="nvim"

# Projects directory - used by ranger and other tools
export PROJECTS_DIR="$HOME/projects"

# XDG Base Directory Specification
export XDG_CONFIG_HOME="$HOME/.config"
export XDG_DATA_HOME="$HOME/.local/share"
export XDG_CACHE_HOME="$HOME/.cache"
export XDG_STATE_HOME="$HOME/.local/state"

# History configuration
export HISTFILE="$HOME/.zsh_history"
export HISTSIZE=10000
export SAVEHIST=10000

# ============================================================================
# Zsh Options
# ============================================================================

# History
setopt EXTENDED_HISTORY          # Write timestamp to history file
setopt HIST_EXPIRE_DUPS_FIRST    # Expire duplicate entries first
setopt HIST_IGNORE_DUPS          # Don't record duplicate entries
setopt HIST_IGNORE_SPACE         # Don't record entries starting with space
setopt HIST_VERIFY               # Don't execute immediately upon history expansion
setopt SHARE_HISTORY             # Share history between sessions

# Directory navigation
setopt AUTO_CD                   # Change directory by typing directory name
setopt AUTO_PUSHD                # Push directories onto stack
setopt PUSHD_IGNORE_DUPS         # Don't push duplicates
setopt PUSHD_SILENT              # Don't print directory stack

# Completion
setopt COMPLETE_IN_WORD          # Complete from both ends of a word
setopt ALWAYS_TO_END             # Move cursor to end of word after completion
setopt AUTO_MENU                 # Show completion menu on successive tab press

# Correction
setopt CORRECT                   # Command auto-correction

# ============================================================================
# Completion System
# ============================================================================

# Initialize completion system
autoload -Uz compinit
compinit

# Completion styling
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}' # Case insensitive
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
zstyle ':completion:*' special-dirs true

# ============================================================================
# Prompt Configuration
# ============================================================================

# Enable parameter expansion in prompts
setopt PROMPT_SUBST

# Load version control info
autoload -Uz vcs_info
precmd_vcs_info() { vcs_info }
precmd_functions+=( precmd_vcs_info )

# Git info configuration
zstyle ':vcs_info:git:*' formats ' %F{yellow}(%b)%f'
zstyle ':vcs_info:*' enable git

# Custom prompt (Gruvbox colors)
PROMPT='%F{green}%n%f@%F{blue}%m%f %F{yellow}%~%f${vcs_info_msg_0_}
%F{magenta}❯%f '

# Right prompt with time
RPROMPT='%F{242}%*%f'

# ============================================================================
# Aliases
# ============================================================================

# Navigation
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias ~='cd ~'
alias -- -='cd -'

# List files
alias ls='ls --color=auto'
alias ll='ls -lah'
alias la='ls -A'
alias l='ls -CF'

# Safety nets
alias rm='rm -i'
alias cp='cp -i'
alias mv='mv -i'

# Directory shortcuts
alias proj='cd $PROJECTS_DIR'

# Git shortcuts
alias g='git'
alias gs='git status'
alias ga='git add'
alias gc='git commit'
alias gp='git push'
alias gl='git log --oneline --graph --decorate'
alias gd='git diff'

# Editor shortcuts
alias v='nvim'
alias vi='nvim'
alias vim='nvim'

# System monitoring
alias top='btop'
alias htop='btop'

# Network
alias ip='ip -c'
alias ports='netstat -tulanp'

# Tools
alias r='ranger'
alias z='zellij'
alias nf='neofetch'

# macOS specific aliases
if [[ "$OSTYPE" == "darwin"* ]]; then
  alias brewup='brew update && brew upgrade && brew cleanup'
  alias flushdns='sudo dscacheutil -flushcache; sudo killall -HUP mDNSResponder'
  alias showfiles='defaults write com.apple.finder AppleShowAllFiles YES; killall Finder'
  alias hidefiles='defaults write com.apple.finder AppleShowAllFiles NO; killall Finder'
fi

# ============================================================================
# Functions
# ============================================================================

# Create directory and cd into it
mkcd() {
  mkdir -p "$1" && cd "$1"
}

# Quick backup of a file
backup() {
  cp "$1" "${1}.backup.$(date +%Y%m%d_%H%M%S)"
}

# Extract various archive formats
extract() {
  if [ -f "$1" ]; then
    case "$1" in
      *.tar.bz2)   tar xjf "$1"    ;;
      *.tar.gz)    tar xzf "$1"    ;;
      *.tar.xz)    tar xJf "$1"    ;;
      *.bz2)       bunzip2 "$1"    ;;
      *.rar)       unrar x "$1"    ;;
      *.gz)        gunzip "$1"     ;;
      *.tar)       tar xf "$1"     ;;
      *.tbz2)      tar xjf "$1"    ;;
      *.tgz)       tar xzf "$1"    ;;
      *.zip)       unzip "$1"      ;;
      *.Z)         uncompress "$1" ;;
      *.7z)        7z x "$1"       ;;
      *)           echo "'$1' cannot be extracted via extract()" ;;
    esac
  else
    echo "'$1' is not a valid file"
  fi
}

# Find file by name in current directory
ff() {
  find . -type f -iname "*$1*"
}

# Find directory by name
fd() {
  find . -type d -iname "*$1*"
}

# Quick note taking
note() {
  local notes_dir="$HOME/notes"
  mkdir -p "$notes_dir"
  local note_file="$notes_dir/$(date +%Y-%m-%d).md"

  if [ $# -eq 0 ]; then
    $EDITOR "$note_file"
  else
    echo "$(date +%H:%M:%S) - $*" >> "$note_file"
  fi
}

# ============================================================================
# Tool Integrations
# ============================================================================

# Load colors and icons for sketchybar (if they exist)
[ -f "$XDG_CONFIG_HOME/colors.sh" ] && source "$XDG_CONFIG_HOME/colors.sh"
[ -f "$XDG_CONFIG_HOME/icons.sh" ] && source "$XDG_CONFIG_HOME/icons.sh"

# Zellij auto-attach (optional - uncomment if desired)
# if [[ -z "$ZELLIJ" ]]; then
#   if [[ "$ZELLIJ_AUTO_ATTACH" == "true" ]]; then
#     zellij attach -c
#   fi
# fi

# ============================================================================
# Local Configuration
# ============================================================================

# Source local configuration if it exists
[ -f "$HOME/.zshrc.local" ] && source "$HOME/.zshrc.local"

# ============================================================================
# Welcome Message
# ============================================================================

# Show neofetch on new terminal (optional - comment out if not desired)
# if command -v neofetch &> /dev/null; then
#   neofetch
# fi
