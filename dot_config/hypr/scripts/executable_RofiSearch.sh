#!/usr/bin/env bash
# ==================================================
#  KoolDots (2026)
#  Project URL: https://github.com/LinuxBeginnings
#  License: GNU GPLv3
#  SPDX-License-Identifier: GPL-3.0-or-later
# ==================================================
# For Searching via web browsers

if ! command -v jq >/dev/null 2>&1; then
    notify-send -u low "Rofi Search" "jq is required for URL encoding. Please install jq."
    exit 1
fi

# Search engine ({} is replaced by the URL-encoded query)
Search_Engine="https://www.google.com/search?q={}"

# Rofi theme and message
rofi_theme="${XDG_CONFIG_HOME:-$HOME/.config}/hypr/rofi/config-search.rasi"
msg='‼️ **note** ‼️ search via default web browser'

# Kill Rofi if already running before execution
if pgrep -x "rofi" >/dev/null; then
    pkill rofi
fi

# Open Rofi and pass the selected query to xdg-open for the configured search engine
"${XDG_CONFIG_HOME:-$HOME/.config}/hypr/scripts/RofiFocusedWallpaperLink.sh" >/dev/null 2>&1 || true
query=$(printf '' | rofi -dmenu -config "$rofi_theme" -mesg "$msg")

if [[ -z "$query" ]]; then
    exit 0
fi

encoded_query=$(printf '%s' "$query" | jq -sRr @uri)
if [[ "$Search_Engine" == *"{}"* ]]; then
    search_url="${Search_Engine//\{\}/$encoded_query}"
else
    search_url="${Search_Engine}${encoded_query}"
fi
xdg-open "$search_url" >/dev/null 2>&1 &
