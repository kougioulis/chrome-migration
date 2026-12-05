#!/usr/bin/env bash
set -euo pipefail

CHROMIUM_PROFILE="$HOME/snap/chromium/common/chromium"
CHROME_PROFILE="$HOME/.config/google-chrome"
TIMESTAMP="$(date +%Y%m%d-%H%M%S)"
BACKUP="$HOME/.config/google-chrome.backup-$TIMESTAMP"

echo "=== Chromium → Google Chrome profile migration ==="
echo

# Check that Chromium profile exists
if [[ ! -d "$CHROMIUM_PROFILE" ]]; then
    echo "ERROR: Chromium profile not found:"
    echo "  $CHROMIUM_PROFILE"
    exit 1
fi

echo "Chromium profile:"
echo "  $CHROMIUM_PROFILE"
echo

# Make sure browsers are not running
if pgrep -x chromium >/dev/null || pgrep -x chrome >/dev/null || pgrep -x google-chrome >/dev/null; then
    echo "ERROR: Chromium or Chrome is still running."
    echo
    echo "Please close both browsers completely and run this script again."
    exit 1
fi

# Show what we're about to do
echo "This script will:"
echo "  1. Back up your existing Chrome profile to:"
echo "     $BACKUP"
echo "  2. Copy the Chromium profile into:"
echo "     $CHROME_PROFILE"
echo
read -r -p "Continue? [y/N] " answer

if [[ ! "$answer" =~ ^[Yy]$ ]]; then
    echo "Cancelled."
    exit 0
fi

echo
echo "Creating Chrome config directory..."
mkdir -p "$HOME/.config"

# Back up existing Chrome profile if it exists
if [[ -d "$CHROME_PROFILE" ]]; then
    echo "Backing up existing Chrome profile..."
    mv "$CHROME_PROFILE" "$BACKUP"
else
    echo "No existing Chrome profile found."
fi

# Create destination
mkdir -p "$CHROME_PROFILE"

echo "Copying Chromium profile..."
cp -a "$CHROMIUM_PROFILE"/. "$CHROME_PROFILE"/

# Make sure the current user owns the copied files
echo "Fixing file ownership..."
chown -R "$(id -u):$(id -g)" "$CHROME_PROFILE"

echo
echo "=========================================="
echo "Migration completed successfully."
echo "=========================================="
echo
echo "Chrome profile:"
echo "  $CHROME_PROFILE"
echo
if [[ -d "$BACKUP" ]]; then
    echo "Original Chrome backup:"
    echo "  $BACKUP"
fi
echo
echo "Start Chrome with:"
echo "  google-chrome"
echo
echo "IMPORTANT:"
echo "Do NOT delete the Chromium profile or the Chrome backup yet."
echo "First verify your bookmarks, tabs, history, extensions, passwords,"
echo "and logged-in websites."
echo
