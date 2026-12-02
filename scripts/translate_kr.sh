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

search_result='trans -p '$word
# $search_result
echo $search_result
# trans -p $word
# sonucu bildirim olarak gonder
# notify-send -t 6000 "$word" "$definitions"
# notify-send -t 6000 trans -p $word
