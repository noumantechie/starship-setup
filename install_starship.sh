#!/usr/bin/env bash
# Save as install_starship_user.sh, then run: bash install_starship_user.sh

set -e

echo "1) Installing Starship..."
curl -sS https://starship.rs/install.sh | sh

echo "2) Making sure ~/.config exists..."
mkdir -p "$HOME/.config"

echo "3) Adding init line to ~/.bashrc (if bash)."
if ! grep -q 'starship init' "$HOME/.bashrc" 2>/dev/null; then
  echo 'unset PS1' >> "$HOME/.bashrc"
  echo 'eval "$(starship init bash)"' >> "$HOME/.bashrc"
fi

echo "4) Writing starship config (~/.config/starship.toml)..."
cat > "$HOME/.config/starship.toml" <<'TOML'
# ~/.config/starship.toml
# Minimal fancy prompt: username 🌐 hostname ~ ➜

add_newline = false
format = "$username 🌐 $hostname $directory $character"

[username]
show_always = true
format = "[$user]($style) "
style_user = "bold blue"   # ✅ Fixed

[hostname]
format = "[$hostname]($style) "
style = "bold yellow"
ssh_only = false

[directory]
format = "[$path]($style) "
style = "dimmed cyan"

[git_branch]
disabled = true
[git_status]
disabled = true

[character]
success_symbol = "➜"
error_symbol = "✗"
format = "[$symbol]($style) "
TOML

echo "5) Reloading shell config..."
source "$HOME/.bashrc"

echo "✅ Done. Open a new terminal or run: exec \$SHELL"
