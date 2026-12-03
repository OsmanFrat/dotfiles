#!/usr/bin/env bash

# Priority:
# 1) argument
# 2) clipboard (Neovim yank)
# 3) primary selection (mouse select)
word="${1:-$(wl-paste 2>/dev/null || wl-paste -p 2>/dev/null)}"

# Empty or invalid input
if [[ -z "$word" || "$word" =~ [\/[:space:]] ]]; then
  notify-send -u critical -t 3000 "Invalid input"
  exit 0
fi

search_result=$(trans ko:tr $word)
last_line=$("tail -n 10 $search_result")
echo "$search_result"
echo "--------------------------------------------------------"
echo "$last_line"
notify-send -t 16000 "$last_line"
