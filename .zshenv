#!/bin/zsh
# ~/.zshenv - Zsh environment file (sourced for all shells)

# ============================================================================
# XDG Base Directory Specification
# ============================================================================
# These should be set early, as other configs may depend on them

export XDG_CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"
export XDG_DATA_HOME="${XDG_DATA_HOME:-$HOME/.local/share}"
export XDG_CACHE_HOME="${XDG_CACHE_HOME:-$HOME/.cache}"
export XDG_STATE_HOME="${XDG_STATE_HOME:-$HOME/.local/state}"

# ============================================================================
# Essential Environment Variables
# ============================================================================

# Default editor
export EDITOR="${EDITOR:-nvim}"
export VISUAL="${VISUAL:-nvim}"

# Projects directory
export PROJECTS_DIR="${PROJECTS_DIR:-$HOME/projects}"

# ============================================================================
# Tool Configuration Paths
# ============================================================================

# Zsh
export ZDOTDIR="${ZDOTDIR:-$HOME}"

# Less
export LESSHISTFILE="${XDG_STATE_HOME}/less/history"

# Rust
export CARGO_HOME="${XDG_DATA_HOME}/cargo"
export RUSTUP_HOME="${XDG_DATA_HOME}/rustup"

# Node.js
export NODE_REPL_HISTORY="${XDG_DATA_HOME}/node_repl_history"
export NPM_CONFIG_USERCONFIG="${XDG_CONFIG_HOME}/npm/npmrc"

# Docker
export DOCKER_CONFIG="${XDG_CONFIG_HOME}/docker"

# Kubernetes
export KUBECONFIG="${XDG_CONFIG_HOME}/kube/config"

# ============================================================================
# Local Environment Configuration
# ============================================================================

# Source local environment configuration if it exists
[ -f "$HOME/.zshenv.local" ] && source "$HOME/.zshenv.local"
