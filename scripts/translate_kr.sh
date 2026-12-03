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

# search_result=$(trans :tr $word | tail -2)
search_result=$(trans :tr $word)
while (<>) {
    s/ \e[ #%()*+\-.\/]. |
       \e\[ [ -?]* [@-~] | # CSI ... Cmd
       \e\] .*? (?:\e\\|[\a\x9c]) | # OSC ... (ST|BEL)
       \e[P^_] .*? (?:\e\\|\x9c) | # (DCS|PM|APC) ... ST
       \e. //xg;
    print;
}
# notify_result=$(notify-send -t 16000 "$search_result")
notify_result=$(notify-send -t 16000 "(trans :tr $word | tail -2)")
echo "$search_result"
