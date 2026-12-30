#!/bin/bash
# install.sh [seconds]: puts crt-demos in your home folder; with a number, also plays the demos after so many seconds without mouse or keyboard
set -e; cd "$(dirname "$0")"; B=~/.local/bin; A=~/.local/share/applications; S=~/.config/systemd/user
for p in python3 mpv retroarch gpu-screen-recorder pgrep; do command -v $p > /dev/null || echo "note: $p is not installed"; done
mkdir -p $B $A; install -m 755 crt-demos $B/
entry() { printf '[Desktop Entry]\nType=Application\nName=%s\nComment=%s\nExec=%s\nIcon=retroarch\nTerminal=%s\n' "$2" "$3" "$4" "$5" > "$A/$1.desktop"; }
entry crt-demos "CRT Demos" "Plays your recorded games" "$B/crt-demos" false
entry crt-demos-record "Record a CRT demo" "Play a game and record the session" "$B/crt-demos record" true
if [[ "$1" =~ ^[0-9]+$ ]]; then
	mkdir -p $S; printf '[Unit]\nDescription=Plays recorded games when nobody is at the computer\nPartOf=graphical-session.target\nAfter=graphical-session.target\n[Service]\nExecStart=%%h/.local/bin/crt-demos watch %s\nRestart=on-failure\n[Install]\nWantedBy=graphical-session.target\n' "$1" > $S/crt-demos.service
	systemctl --user daemon-reload; systemctl --user enable crt-demos.service; systemctl --user restart crt-demos.service
	echo "The demos play after $1 seconds. Off again: systemctl --user disable --now crt-demos"
fi
echo "Installed. Record something first: crt-demos record"
