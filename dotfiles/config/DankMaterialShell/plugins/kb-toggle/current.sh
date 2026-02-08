#!/usr/bin/env bash

layout="$(hyprctl devices -j | jq -r '.keyboards[] | select(.main==true) | .active_keymap')"

case "$layout" in
  "English (US)")   echo "en-US" ;;
  "Serbian")        echo "sr-RS" ;;
  "Serbian (Latin)")echo "sr-Latn-RS" ;;
  "German")         echo "de-DE" ;;
  "French")         echo "fr-FR" ;;
  *)                echo "$layout" ;;
esac
