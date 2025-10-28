#!/bin/zsh
# ~/.zprofile - Zsh login shell configuration

# ============================================================================
# PATH Configuration
# ============================================================================

# Homebrew (macOS)
if [[ "$OSTYPE" == "darwin"* ]]; then
  # Apple Silicon Macs
  if [[ -d "/opt/homebrew" ]]; then
    eval "$(/opt/homebrew/bin/brew shellenv)"
  # Intel Macs
  elif [[ -d "/usr/local/bin" ]]; then
    export PATH="/usr/local/bin:$PATH"
  fi
fi

# User binaries
export PATH="$HOME/.local/bin:$PATH"
export PATH="$HOME/bin:$PATH"

# Rust/Cargo
if [[ -d "$HOME/.cargo" ]]; then
  export PATH="$HOME/.cargo/bin:$PATH"
  export CARGO_HOME="$HOME/.cargo"
  export RUSTUP_HOME="$HOME/.rustup"
fi

# Go
if [[ -d "$HOME/go" ]]; then
  export GOPATH="$HOME/go"
  export PATH="$GOPATH/bin:$PATH"
fi

# Node.js (nvm)
if [[ -d "$HOME/.nvm" ]]; then
  export NVM_DIR="$HOME/.nvm"
  [ -s "$NVM_DIR/nvm.sh" ] && source "$NVM_DIR/nvm.sh"
fi

# Python
if [[ -d "$HOME/.local/bin" ]]; then
  export PATH="$HOME/.local/bin:$PATH"
fi

# Ruby (rbenv)
if command -v rbenv &> /dev/null; then
  eval "$(rbenv init - zsh)"
fi

# ============================================================================
# macOS Specific Configuration
# ============================================================================

if [[ "$OSTYPE" == "darwin"* ]]; then
  # Set architecture for Homebrew on Apple Silicon
  if [[ $(uname -m) == "arm64" ]]; then
    export HOMEBREW_PREFIX="/opt/homebrew"
  else
    export HOMEBREW_PREFIX="/usr/local"
  fi

  # Add Homebrew sbin to PATH
  export PATH="$HOMEBREW_PREFIX/sbin:$PATH"

  # Homebrew configuration
  export HOMEBREW_NO_ANALYTICS=1
  export HOMEBREW_NO_AUTO_UPDATE=1

  # Java (if installed via Homebrew)
  if [[ -d "$HOMEBREW_PREFIX/opt/openjdk" ]]; then
    export PATH="$HOMEBREW_PREFIX/opt/openjdk/bin:$PATH"
    export JAVA_HOME="$HOMEBREW_PREFIX/opt/openjdk"
  fi
fi

# ============================================================================
# Color Support
# ============================================================================

# Enable color support for various commands
export CLICOLOR=1
export LSCOLORS=ExGxBxDxCxEgEdxbxgxcxd

# GNU ls colors (for Linux or GNU coreutils on macOS)
if command -v dircolors &> /dev/null; then
  eval "$(dircolors -b)"
fi

# ============================================================================
# Tool Configuration
# ============================================================================

# FZF configuration
export FZF_DEFAULT_OPTS="
  --color=fg:#ebdbb2,bg:#282828,hl:#fabd2f
  --color=fg+:#ebdbb2,bg+:#3c3836,hl+:#fabd2f
  --color=info:#83a598,prompt:#bdae93,pointer:#fb4934
  --color=marker:#fb4934,spinner:#fabd2f,header:#928374
  --border
  --height=40%
  --reverse
"

# Less configuration
export LESS="-R -M -i"
export LESSHISTFILE="-"

# Pager
export PAGER="less"

# Man pages colors (using bat if available)
if command -v bat &> /dev/null; then
  export MANPAGER="sh -c 'col -bx | bat -l man -p'"
fi

# GPG TTY
export GPG_TTY=$(tty)

# ============================================================================
# Language & Locale
# ============================================================================

export LANG="en_US.UTF-8"
export LC_ALL="en_US.UTF-8"
export LC_CTYPE="en_US.UTF-8"

# ============================================================================
# Local Profile Configuration
# ============================================================================

# Source local profile configuration if it exists
[ -f "$HOME/.zprofile.local" ] && source "$HOME/.zprofile.local"
