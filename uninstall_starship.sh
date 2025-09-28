#!/usr/bin/env bash
# uninstall_starship.sh
# Script to completely remove Starship prompt

set -e

echo "1) Removing Starship binary (if installed)..."
sudo rm -f /usr/local/bin/starship
sudo rm -f /usr/bin/starship

echo "2) Removing Starship config file..."
rm -rf "$HOME/.config/starship.toml"

echo "3) Cleaning up .bashrc from Starship init line..."
if grep -q 'starship init' "$HOME/.bashrc" 2>/dev/null; then
  sed -i '/starship init/d' "$HOME/.bashrc"
  echo "   -> Removed 'starship init' line from ~/.bashrc"
fi

echo "4) Cleaning up .zshrc (if present)..."
if [ -f "$HOME/.zshrc" ] && grep -q 'starship init' "$HOME/.zshrc"; then
  sed -i '/starship init/d' "$HOME/.zshrc"
  echo "   -> Removed 'starship init' line from ~/.zshrc"
fi

echo "✅ Starship completely uninstalled."
echo "🔄 Restarting shell..."
exec $SHELL
