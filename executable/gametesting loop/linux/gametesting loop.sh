#!/bin/sh
printf '\033c\033]0;%s\a' Gamble GameJam
base_path="$(dirname "$(realpath "$0")")"
"$base_path/gametesting loop.x86_64" "$@"
