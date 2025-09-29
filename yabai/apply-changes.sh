#!/usr/bin/env sh

echo "Applying yabai configuration changes..."

# First, run the space initialization to clean up
echo "1. Cleaning up excessive spaces and initializing workspaces..."
~/.config/yabai/init-spaces.sh

# Restart yabai to apply the new configuration
echo "2. Restarting yabai to apply new rules..."
yabai --restart-service

echo "✅ Configuration applied!"
echo ""
echo "Your new workspace setup:"
echo "- Workspace 1: Kitty (floating)"
echo "- Workspace 2: Browsers (Firefox, Brave, Safari - tiled)"
echo "- Workspace 3: Development (Cursor, Repo Prompt - tiled)"
echo "- Workspace 6: Spotify"
echo ""
echo "Note: Apps will automatically open in their assigned workspaces from now on."