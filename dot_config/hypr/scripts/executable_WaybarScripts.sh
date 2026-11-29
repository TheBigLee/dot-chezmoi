#!/usr/bin/env bash
# ==================================================
#  KoolDots (2026)
#  Project URL: https://github.com/LinuxBeginnings
#  License: GNU GPLv3
#  SPDX-License-Identifier: GPL-3.0-or-later
# ==================================================
# Launcher for the Waybar modules (file manager, terminal, btop, nvtop, nmtui).
#
# Default terminal and file manager.
config_home="${XDG_CONFIG_HOME:-$HOME/.config}"
hypr_dir="$config_home/hypr"
scripts_dir="$hypr_dir/scripts"
iDIR="$config_home/swaync/images"

notify_msg() {
  local urgency="${1:-low}" body="${2:-}"
  command -v notify-send >/dev/null 2>&1 || return 0
  if [[ -f "$iDIR/error.png" ]]; then
    notify-send -u "$urgency" -i "$iDIR/error.png" "Waybar: launcher" "$body"
  else
    notify-send -u "$urgency" "Waybar: launcher" "$body"
  fi
}

term="kitty"
files="thunar"

# Terminal-backed actions. Prefers LaunchTerminal.sh, which knows the payload
# syntax of each terminal and falls back through the installed ones; the inline
# path only covers installs that predate that script.
launch_terminal() {
  local payload="${1:-}"
  if [[ -x "$scripts_dir/LaunchTerminal.sh" ]]; then
    "$scripts_dir/LaunchTerminal.sh" "$term" "$payload"
    return $?
  fi
  if [[ -n "$payload" ]]; then
    $term --title "$payload" sh -c "$payload"
  else
    $term &
  fi
}

launch_files() {
  if [[ -x "$scripts_dir/LaunchFileManager.sh" ]]; then
    "$scripts_dir/LaunchFileManager.sh" "$files" "$term"
    return $?
  fi
  if [[ -z "$files" ]]; then
    notify_msg low "No file manager configured (files= in WaybarScripts.sh)."
    return 1
  fi
  eval "$files &"
}

case "${1:-}" in
--btop)
  launch_terminal btop
  ;;
--nvtop)
  launch_terminal nvtop
  ;;
--nmtui)
  launch_terminal nmtui
  ;;
--term)
  launch_terminal
  ;;
--files)
  launch_files
  ;;
*)
  echo "Usage: $0 [--btop | --nvtop | --nmtui | --term | --files]"
  echo "--btop       : Open btop in a new term"
  echo "--nvtop      : Open nvtop in a new term"
  echo "--nmtui      : Open nmtui in a new term"
  echo "--term       : Launch a term window"
  echo "--files      : Launch a file manager"
  echo
  echo "Defaults are set at the top of WaybarScripts.sh (term / files)"
  ;;
esac
