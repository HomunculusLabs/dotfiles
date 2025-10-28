#!/bin/bash
# Dotfiles installation script
# Symlinks all configuration files to their appropriate locations

set -e  # Exit on error

# ============================================================================
# Configuration
# ============================================================================

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BACKUP_DIR="$HOME/.dotfiles_backup_$(date +%Y%m%d_%H%M%S)"
DRY_RUN=false
FORCE=false
VERBOSE=false

# ============================================================================
# Colors
# ============================================================================

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[0;33m'
BLUE='\033[0;34m'
MAGENTA='\033[0;35m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

# ============================================================================
# Helper Functions
# ============================================================================

info() {
  echo -e "${BLUE}[INFO]${NC} $1"
}

success() {
  echo -e "${GREEN}[SUCCESS]${NC} $1"
}

warning() {
  echo -e "${YELLOW}[WARNING]${NC} $1"
}

error() {
  echo -e "${RED}[ERROR]${NC} $1"
}

verbose() {
  if $VERBOSE; then
    echo -e "${CYAN}[VERBOSE]${NC} $1"
  fi
}

# ============================================================================
# Usage
# ============================================================================

usage() {
  cat << EOF
Usage: $(basename "$0") [OPTIONS]

Install dotfiles by creating symlinks to configuration files.

OPTIONS:
  -h, --help          Show this help message
  -d, --dry-run       Show what would be done without making changes
  -f, --force         Overwrite existing files without backing up
  -v, --verbose       Show detailed output
  --no-deps           Skip dependency checks
  --backup-only       Only backup existing configs, don't install

EXAMPLES:
  $(basename "$0")              # Normal installation
  $(basename "$0") --dry-run    # Preview changes
  $(basename "$0") --force      # Overwrite existing files

EOF
  exit 0
}

# ============================================================================
# Parse Arguments
# ============================================================================

SKIP_DEPS=false
BACKUP_ONLY=false

while [[ $# -gt 0 ]]; do
  case $1 in
    -h|--help)
      usage
      ;;
    -d|--dry-run)
      DRY_RUN=true
      shift
      ;;
    -f|--force)
      FORCE=true
      shift
      ;;
    -v|--verbose)
      VERBOSE=true
      shift
      ;;
    --no-deps)
      SKIP_DEPS=true
      shift
      ;;
    --backup-only)
      BACKUP_ONLY=true
      shift
      ;;
    *)
      error "Unknown option: $1"
      usage
      ;;
  esac
done

# ============================================================================
# Main Functions
# ============================================================================

check_dependencies() {
  info "Checking dependencies..."

  local missing_deps=()
  local optional_deps=()

  # Required dependencies
  local required=(git zsh)

  # Optional dependencies
  local optional=(neofetch ranger btop zellij yabai skhd sketchybar)

  # Check required
  for cmd in "${required[@]}"; do
    if ! command -v "$cmd" &> /dev/null; then
      missing_deps+=("$cmd")
    else
      verbose "✓ Found: $cmd"
    fi
  done

  # Check optional
  for cmd in "${optional[@]}"; do
    if ! command -v "$cmd" &> /dev/null; then
      optional_deps+=("$cmd")
    else
      verbose "✓ Found: $cmd"
    fi
  done

  # Report required missing dependencies
  if [ ${#missing_deps[@]} -gt 0 ]; then
    error "Missing required dependencies: ${missing_deps[*]}"
    echo ""
    echo "Install them with:"
    if [[ "$OSTYPE" == "darwin"* ]]; then
      echo "  brew install ${missing_deps[*]}"
    else
      echo "  sudo apt-get install ${missing_deps[*]}"  # Adjust for your distro
    fi
    return 1
  fi

  # Report optional missing dependencies
  if [ ${#optional_deps[@]} -gt 0 ]; then
    warning "Optional dependencies not found: ${optional_deps[*]}"
    echo ""
    echo "Install them with:"
    if [[ "$OSTYPE" == "darwin"* ]]; then
      echo "  brew install neofetch ranger btop"
      echo "  brew install zellij"
      echo "  brew install koekeishiya/formulae/yabai"
      echo "  brew install koekeishiya/formulae/skhd"
      echo "  brew tap FelixKratz/formulae"
      echo "  brew install sketchybar"
    else
      echo "  sudo apt-get install neofetch ranger btop"  # Adjust for your distro
    fi
    echo ""
  fi

  success "Dependency check complete"
  return 0
}

backup_file() {
  local file="$1"

  if [ -e "$file" ] || [ -L "$file" ]; then
    if $DRY_RUN; then
      info "[DRY RUN] Would backup: $file"
      return
    fi

    mkdir -p "$BACKUP_DIR"
    local backup_path="$BACKUP_DIR/${file#$HOME/}"
    mkdir -p "$(dirname "$backup_path")"

    if [ -L "$file" ]; then
      verbose "Removing symlink: $file"
      rm "$file"
    else
      verbose "Backing up: $file -> $backup_path"
      mv "$file" "$backup_path"
    fi
  fi
}

create_symlink() {
  local source="$1"
  local target="$2"

  # Check if target already exists and is correct
  if [ -L "$target" ]; then
    local current_source=$(readlink "$target")
    if [ "$current_source" = "$source" ]; then
      verbose "Already linked: $target -> $source"
      return
    fi
  fi

  if $DRY_RUN; then
    info "[DRY RUN] Would link: $target -> $source"
    return
  fi

  # Backup existing file if needed
  if [ -e "$target" ] || [ -L "$target" ]; then
    if $FORCE; then
      rm -rf "$target"
    else
      backup_file "$target"
    fi
  fi

  # Create parent directory if needed
  mkdir -p "$(dirname "$target")"

  # Create symlink
  ln -s "$source" "$target"
  success "Linked: $target -> $source"
}

install_configs() {
  info "Installing configuration files..."

  # Shell configs
  create_symlink "$DOTFILES_DIR/.zshrc" "$HOME/.zshrc"
  create_symlink "$DOTFILES_DIR/.zshenv" "$HOME/.zshenv"
  create_symlink "$DOTFILES_DIR/.zprofile" "$HOME/.zprofile"

  # Color and icon configs
  create_symlink "$DOTFILES_DIR/colors.sh" "$HOME/.config/colors.sh"
  create_symlink "$DOTFILES_DIR/icons.sh" "$HOME/.config/icons.sh"

  # Tool configs
  create_symlink "$DOTFILES_DIR/btop" "$HOME/.config/btop"
  create_symlink "$DOTFILES_DIR/neofetch" "$HOME/.config/neofetch"
  create_symlink "$DOTFILES_DIR/ranger" "$HOME/.config/ranger"
  create_symlink "$DOTFILES_DIR/zellij" "$HOME/.config/zellij"

  # macOS specific configs
  if [[ "$OSTYPE" == "darwin"* ]]; then
    create_symlink "$DOTFILES_DIR/sketchybar" "$HOME/.config/sketchybar"
    create_symlink "$DOTFILES_DIR/skhd" "$HOME/.config/skhd"
    create_symlink "$DOTFILES_DIR/yabai" "$HOME/.config/yabai"
  fi

  success "Configuration files installed"
}

create_directories() {
  info "Creating necessary directories..."

  local dirs=(
    "$HOME/.config"
    "$HOME/.local/bin"
    "$HOME/.local/share"
    "$HOME/.cache"
    "$HOME/.local/state"
    "$HOME/projects"
  )

  for dir in "${dirs[@]}"; do
    if $DRY_RUN; then
      info "[DRY RUN] Would create directory: $dir"
    else
      mkdir -p "$dir"
      verbose "Created: $dir"
    fi
  done

  success "Directories created"
}

post_install() {
  info "Running post-installation tasks..."

  if $DRY_RUN; then
    info "[DRY RUN] Would run post-installation tasks"
    return
  fi

  # Make scripts executable
  chmod +x "$DOTFILES_DIR/neofetch"/*.sh 2>/dev/null || true
  chmod +x "$DOTFILES_DIR/ranger"/*.sh 2>/dev/null || true
  chmod +x "$DOTFILES_DIR/yabai"/*.sh 2>/dev/null || true

  # macOS specific post-install
  if [[ "$OSTYPE" == "darwin"* ]]; then
    # Make sketchybar and skhd executables
    if [ -d "$DOTFILES_DIR/sketchybar" ]; then
      chmod +x "$DOTFILES_DIR/sketchybar/sketchybarrc"
      chmod +x "$DOTFILES_DIR/sketchybar/plugins"/*.sh 2>/dev/null || true
    fi

    # Load yabai and skhd services if they're installed
    if command -v yabai &> /dev/null; then
      info "To start yabai, run: yabai --start-service"
    fi

    if command -v skhd &> /dev/null; then
      info "To start skhd, run: skhd --start-service"
    fi

    if command -v sketchybar &> /dev/null; then
      info "To start sketchybar, run: brew services start sketchybar"
    fi
  fi

  # Change default shell to zsh if not already
  if [ "$SHELL" != "$(which zsh)" ]; then
    warning "Default shell is not zsh"
    echo "To change your default shell to zsh, run:"
    echo "  chsh -s $(which zsh)"
  fi

  success "Post-installation complete"
}

# ============================================================================
# Main
# ============================================================================

main() {
  echo ""
  echo "╔════════════════════════════════════════╗"
  echo "║     Dotfiles Installation Script      ║"
  echo "╚════════════════════════════════════════╝"
  echo ""

  if $DRY_RUN; then
    warning "Running in DRY RUN mode - no changes will be made"
    echo ""
  fi

  # Check dependencies
  if ! $SKIP_DEPS; then
    check_dependencies || {
      error "Dependency check failed"
      exit 1
    }
    echo ""
  fi

  # Create directories
  create_directories
  echo ""

  # Backup only mode
  if $BACKUP_ONLY; then
    info "Backup only mode - backing up existing configs"
    backup_file "$HOME/.zshrc"
    backup_file "$HOME/.zshenv"
    backup_file "$HOME/.zprofile"
    success "Backup complete: $BACKUP_DIR"
    exit 0
  fi

  # Install configs
  install_configs
  echo ""

  # Post-install
  post_install
  echo ""

  # Summary
  echo "╔════════════════════════════════════════╗"
  echo "║          Installation Complete         ║"
  echo "╚════════════════════════════════════════╝"
  echo ""

  if [ -d "$BACKUP_DIR" ]; then
    info "Backups saved to: $BACKUP_DIR"
  fi

  echo ""
  success "Dotfiles installed successfully!"
  echo ""
  echo "Next steps:"
  echo "  1. Restart your terminal or run: source ~/.zshrc"
  echo "  2. Review the configuration files and customize as needed"
  echo "  3. Edit ~/.zshrc.local for machine-specific settings"
  echo ""

  if $DRY_RUN; then
    warning "This was a DRY RUN - no changes were made"
    echo "Run without --dry-run to actually install"
  fi
}

main "$@"
