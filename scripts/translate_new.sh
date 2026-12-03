#!/usr/bin/env bash

# This script needs(now with -no-ansi option in translate-shell it is optional) to install ansi2txt package from Aur for clearing output for notify-send notification

# Priority:
# 1) argument
# 2) clipboard (Neovim yank)
# 3) primary selection (mouse select)
word="${1:-$(wl-paste 2>/dev/null || wl-paste -p 2>/dev/null)}"

# trans -b -no-ansi -j :@ja+tr+eng $word
trans -sp -show-original=n -show-original-phonetics=n -show-translation=n -show-translation-phonetics=n -show-prompt-message=n -show-languages=n -show-original-dictionary=n -show-dictionary=n -show-alternatives=n $word
search_result=$(trans -b -no-ansi -j :@ja+tr+eng $word)
notify-send -u normal -t 20000 "$word 
$search_result"


# Empty or invalid input
# if [[ -z "$word" || "$word" =~ [\/[:space:]] ]]; then
#   notify-send -u critical -t 3000 "Invalid input"
#   exit 0
# fi


# Get last 2 lines of output with tail command
# search_result=$(trans :tr $word | tail -2)

# Get translation result, remove ANSI color codes with ansi2txt for better result  | ansi2txt | col -b
# trans -p option for listening translation
# notify-send -t 16000 "$search_result"
# echo "$search_result"
