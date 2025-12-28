#!/bin/bash

DIR="$HOME/.config/hypr/wallpaper"
STATE="$HOME/.config/hypr/.last_wallpaper"

# Eğer script "auto" ile çağrılırsa → son wallpaper'ı yükle
if [ "$1" = "auto" ]; then
  [ -f "$STATE" ] || exit 0
  wp=$(cat "$STATE")
  [ -f "$DIR/$wp" ] || exit 0
  pkill swaybg
  swaybg -i "$DIR/$wp" -m fill &
  exit 0
fi

# Normal kullanım → rofi aç
selected=$(ls "$DIR" | rofi -dmenu -p "Wallpaper")

[ -z "$selected" ] && exit 0

# Kaydet
echo "$selected" > "$STATE"

# Değiştir
pkill swaybg
swaybg -i "$DIR/$selected" -m fill &
