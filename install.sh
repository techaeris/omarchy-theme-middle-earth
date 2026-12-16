#!/usr/bin/env bash
set -euo pipefail

# Omarchy 4.6+ "Middle Earth" Theme Installer
# Safe & idempotent: backs up any existing installation before copying.

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
THEME_SLUG="middle-earth"
THEME_DEST="$HOME/.config/omarchy/themes/$THEME_SLUG"
HOOK_DIR="$HOME/.config/omarchy/hooks/theme-set.d"
BG_HOOK_DIR="$HOME/.config/omarchy/hooks/bg-next.d"
LOCAL_BIN_DIR="$HOME/.local/bin"
STRATA_THEMES_DIR="$HOME/.config/strata/themes"

echo "==> Installing Middle Earth theme for Omarchy 4.6+..."

mkdir -p "$HOME/.config/omarchy/themes"

if [[ -d "$THEME_DEST" ]]; then
  BACKUP="${THEME_DEST}.bak.$(date +%Y%m%d-%H%M%S)"
  echo "    Existing theme found — backing up to $BACKUP"
  mv "$THEME_DEST" "$BACKUP"
fi

mkdir -p "$THEME_DEST/backgrounds"

# Copy core Omarchy 4.6 theme files
for f in colors.toml hyprland.lua shell.toml gtk.css strata.toml; do
  if [[ -f "$SCRIPT_DIR/$f" ]]; then
    cp "$SCRIPT_DIR/$f" "$THEME_DEST/$f"
  fi
done

# Copy all 59 wallpapers (4 panoramas + 19 alternating singles + 1 widescreen Gondor landscape + 19 Dogan Ural double-exposure character artworks + 2 emblems + 14 custom character portraits)
for img in "$SCRIPT_DIR/backgrounds/"*; do
  [[ -f "$img" ]] && cp "$img" "$THEME_DEST/backgrounds/"
done
echo "    Installed $(find "$THEME_DEST/backgrounds" -maxdepth 1 -type f | wc -l) wallpapers into $THEME_DEST/backgrounds/"

# Install borderless multi-monitor / aspect-ratio wallpaper adapter
if [[ -f "$SCRIPT_DIR/scripts/adapt-wallpapers.sh" ]]; then
  mkdir -p "$THEME_DEST/scripts" "$LOCAL_BIN_DIR"
  cp "$SCRIPT_DIR/scripts/adapt-wallpapers.sh" "$THEME_DEST/scripts/adapt-wallpapers.sh"
  chmod +x "$THEME_DEST/scripts/adapt-wallpapers.sh"
  ln -sfn "$THEME_DEST/scripts/adapt-wallpapers.sh" "$LOCAL_BIN_DIR/omarchy-adapt-wallpapers"
  echo "    Installed multi-monitor adapter to $LOCAL_BIN_DIR/omarchy-adapt-wallpapers"
fi

# Install optional GTK 3 & GTK 4 theme-set sync hook
if [[ -f "$SCRIPT_DIR/hooks/60-gtk-css-sync" ]]; then
  mkdir -p "$HOOK_DIR"
  cp "$SCRIPT_DIR/hooks/60-gtk-css-sync" "$HOOK_DIR/60-gtk-css-sync"
  chmod +x "$HOOK_DIR/60-gtk-css-sync"
  echo "    Installed GTK 3/4 sync hook to $HOOK_DIR/60-gtk-css-sync"
fi

# Install multi-monitor aspect-ratio hooks for theme & wallpaper changes
if [[ -f "$SCRIPT_DIR/hooks/theme-set" ]]; then
  mkdir -p "$HOOK_DIR"
  cp "$SCRIPT_DIR/hooks/theme-set" "$HOOK_DIR/90-adapt-wallpapers"
  chmod +x "$HOOK_DIR/90-adapt-wallpapers"
  echo "    Installed theme-set wallpaper hook to $HOOK_DIR/90-adapt-wallpapers"
fi

if [[ -f "$SCRIPT_DIR/hooks/bg-next" ]]; then
  mkdir -p "$BG_HOOK_DIR"
  cp "$SCRIPT_DIR/hooks/bg-next" "$BG_HOOK_DIR/90-adapt-wallpapers"
  chmod +x "$BG_HOOK_DIR/90-adapt-wallpapers"
  echo "    Installed bg-next wallpaper hook to $BG_HOOK_DIR/90-adapt-wallpapers"
fi

# Install standalone Strata palette if Strata is installed or configured
if command -v strata >/dev/null 2>&1 || [[ -d "$HOME/.config/strata" ]]; then
  mkdir -p "$STRATA_THEMES_DIR"
  cp "$SCRIPT_DIR/strata.toml" "$STRATA_THEMES_DIR/middle-earth.toml"
  echo "    Installed Strata standalone palette to $STRATA_THEMES_DIR/middle-earth.toml"
  echo "    (If Strata is set to Follow Omarchy Quattro, it will also sync live automatically.)"
fi

echo ""
echo "Middle Earth theme installed cleanly to: $THEME_DEST"
echo ""
echo "To activate the theme:"
echo "  1. Run:   omarchy theme set \"Middle Earth\""
echo "  2. Or open the Theme Picker with: Super + Ctrl + Shift + Space"
echo ""
echo "To cycle through all 59 wallpapers (4 panoramas + 19 singles + 1 widescreen Gondor landscape + 19 Dogan Ural character artworks + 2 emblems + 14 custom character portraits):"
echo "  - Run:    omarchy theme bg next"
echo "  - Or press: Super + Ctrl + Space (Background Switcher)"
echo ""
echo "Multi-monitor / aspect-ratio adaptation (16:9, 21:9, portrait, etc.):"
echo "  - Run once:   omarchy-adapt-wallpapers"
echo "  - Hotplug:    omarchy-adapt-wallpapers --watch"
