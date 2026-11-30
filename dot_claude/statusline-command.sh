#!/usr/bin/env bash

input=$(cat)

dir=$(echo "$input" | jq -r '.workspace.current_dir // .cwd')
model=$(echo "$input" | jq -r '.model.display_name // empty')
used=$(echo "$input" | jq -r '.context_window.used_percentage // empty')

# Git branch
branch=""
if git -C "$dir" rev-parse --git-dir > /dev/null 2>&1; then
  branch=$(git -C "$dir" symbolic-ref --short HEAD 2>/dev/null || git -C "$dir" rev-parse --short HEAD 2>/dev/null)
fi

# Helper: build a 10-char progress bar string for a given percentage
make_bar() {
  local pct="$1"
  local filled empty bar_inner
  filled=$(printf '%.0f' "$(echo "$pct * 10 / 100" | bc -l)")
  empty=$((10 - filled))
  bar_inner=""
  for i in $(seq 1 "$filled"); do bar_inner="${bar_inner}#"; done
  for i in $(seq 1 "$empty");  do bar_inner="${bar_inner}-"; done
  printf '[%s] %.0f%%' "$bar_inner" "$pct"
}

# Build the status line
parts=()

# directory (shortened home)
short_dir="${dir/#$HOME/~}"
parts+=("${short_dir}")

# git branch
if [ -n "$branch" ]; then
  parts+=("git:${branch}")
fi

# model
if [ -n "$model" ]; then
  parts+=("${model}")
fi

# context window: just the percentage number
if [ -n "$used" ]; then
  parts+=("ctx:$(printf '%.0f' "$used")%")
fi

# Rate limits (Claude.ai subscription only; absent for API users)
five_hour_pct=$(echo "$input" | jq -r '.rate_limits.five_hour.used_percentage // empty')
five_hour_reset=$(echo "$input" | jq -r '.rate_limits.five_hour.resets_at // empty')
seven_day_pct=$(echo "$input" | jq -r '.rate_limits.seven_day.used_percentage // empty')
seven_day_reset=$(echo "$input" | jq -r '.rate_limits.seven_day.resets_at // empty')

# Helper: format seconds-remaining until a unix epoch as "Xd Yh Zm" (drops leading zero units)
format_remaining() {
  local epoch="$1"
  local now diff d h m
  now=$(date +%s)
  diff=$((epoch - now))
  if [ "$diff" -le 0 ]; then
    echo "0m"
    return
  fi
  d=$((diff / 86400))
  h=$(((diff % 86400) / 3600))
  m=$(((diff % 3600) / 60))
  if [ "$d" -gt 0 ]; then
    printf '%dd %dh %dm' "$d" "$h" "$m"
  elif [ "$h" -gt 0 ]; then
    printf '%dh %dm' "$h" "$m"
  else
    printf '%dm' "$m"
  fi
}

rate_parts=""
if [ -n "$five_hour_pct" ]; then
  five_hour_str="5h:$(make_bar "$five_hour_pct")"
  if [ -n "$five_hour_reset" ]; then
    five_hour_str="$five_hour_str (in $(format_remaining "$five_hour_reset"))"
  fi
  rate_parts="$five_hour_str"
fi
if [ -n "$seven_day_pct" ]; then
  seven_day_str="7d:$(make_bar "$seven_day_pct")"
  if [ -n "$seven_day_reset" ]; then
    seven_day_str="$seven_day_str (in $(format_remaining "$seven_day_reset"))"
  fi
  if [ -n "$rate_parts" ]; then
    rate_parts="$rate_parts $seven_day_str"
  else
    rate_parts="$seven_day_str"
  fi
fi
if [ -n "$rate_parts" ]; then
  parts+=("$rate_parts")
fi

# Join with separator
result=""
for part in "${parts[@]}"; do
  if [ -z "$result" ]; then
    result="$part"
  else
    result="$result | $part"
  fi
done

printf '%s\n' "$result"
