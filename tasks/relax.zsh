#!/usr/bin/env zsh
# relaxing mode on or off: a silent 4K walk full screen, ambient music behind it (option+M)
set -euo pipefail

MEDIA="${XDG_DATA_HOME:-$HOME/.local/share}/mac_setup/relax"
MUSIC="$MEDIA/music.webm"
VIDEO="$MEDIA/video.webm"
PLAYER=/opt/homebrew/bin/mpv
AEROSPACE=/opt/homebrew/bin/aerospace
PLAYING="mpv .*$MEDIA/"

if [[ "${1:-}" == download ]]; then
    mkdir -p "$MEDIA"
    yt-dlp -f 251 -o "$MUSIC" "https://www.youtube.com/watch?v=4Dm7xEPGsME"
    yt-dlp -f 315 -o "$VIDEO" "https://www.youtube.com/watch?v=-sM_WxDpdqQ"
    exit
fi

if pgrep -qf "$PLAYING"; then
    pkill -f "$PLAYING"
    exit
fi

if [[ ! -f "$MUSIC" || ! -f "$VIDEO" ]]; then
    osascript -e 'display notification "Run: mac do relax download" with title "Relaxing mode has no files yet"'
    exit 1
fi

$PLAYER --no-terminal --no-video --loop-file=inf "$MUSIC" &!
$PLAYER --no-terminal --no-audio --loop-file=inf --hwdec=auto --no-osc --no-border --no-keepaspect-window --panscan=1 "$VIDEO" &!
video=$!
for _ in {1..50}; do
    window=$($AEROSPACE list-windows --all --format '%{app-pid} %{window-id}' | awk -v pid=$video '$1 == pid {print $2}')
    [[ -n "$window" ]] && break
    sleep 0.1
done
$AEROSPACE fullscreen on --no-outer-gaps --window-id "$window"
