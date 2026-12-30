# CRT Demos

Makes a retro gaming corner play by itself, like a shop window in the nineties. It records your games in RetroArch and plays the recordings in random order when nobody is using the computer. Press **Start** on the controller and the game you are looking at opens, ready to play.

Made for a laptop on an old CRT TV, but it works on any screen.

![Nine games showing their own demos](screenshots/wall.jpg)

*Stills from recordings the script made by itself; the CRT look was added for this picture. The games belong to their owners.*

- **`crt-demos`** plays your recordings now, full screen and silent. Any button, key or mouse movement ends it.
- **`crt-demos watch 120`** plays them after two minutes without mouse or keyboard, and waits while you are in a game.
- **`crt-demos record tekken`** starts a game from your playlists and records you until you close it.
- **`crt-demos auto 180 "star fox, tekken 3"`** records by itself: each game runs alone for 180 seconds and shows its own intro and demo. This uses throwaway save folders and leaves your RetroArch settings alone.
- **`crt-demos list`** shows the recordings and which game Start opens for each.

## What you need

- Linux with a Wayland desktop. For `watch`, the desktop must support `ext-idle-notify` (Hyprland does).
- `python3`, `mpv`, `retroarch`, [`gpu-screen-recorder`](https://git.dec05eba.com/gpu-screen-recorder/about/) and `pgrep`
- your own games, scanned into RetroArch playlists

## Install

```
git clone https://github.com/incognikomode/crt-demos
cd crt-demos
bash install.sh 120
```

The number is how many seconds nobody must have touched the mouse or keyboard. Leave it out if you only want to start the demos yourself. The script puts one file in `~/.local/bin`, two entries in your menu and, with a number, a user service.

## Settings

Environment variables; for the service, set them with `systemctl --user edit crt-demos`.

| Name | What it does |
|---|---|
| `CRT_DEMOS_DIR` | folder with the recordings (`~/Videos/crt-demos`) |
| `CRT_DEMOS_SOUND=1` | plays with sound |
| `CRT_DEMOS_SIZE` | size of new recordings (`854x480`, plenty for a CRT) |
| `CRT_DEMOS_SCREEN` | screen to record, such as `HDMI-A-1`, if it picks the wrong one |
| `CRT_DEMOS_START` | number of the Start button, if the wrong button opens the game |

You can add your own `.mkv` or `.mp4` files too. Start their names with the name of the game in your playlist, and Start opens that game.

## Good to know

- The picture is stretched to fill the screen, which is right for a 4:3 CRT behind a widescreen adapter.
- Holding a controller doesn't count as using the computer for the desktop, so the demos wait as long as RetroArch is open.
- On [Omarchy](https://omarchy.org) the demos take the place of its own screensaver.
- Recording uses the processor, so that it works on old computers. RetroArch's own recorder crashed or stopped with some PlayStation games here, which is why the screen is recorded instead.
- Tested on one computer: an HP EliteBook 8460p with Omarchy (Hyprland). Opening a game with the controller's Start button has not been tested by hand yet.
- No games and no recordings are in here, only the stills above. Recordings show other people's games, so think before you share yours.

## Licence

[MIT](LICENSE). Made with a lot of help from Claude, an AI by Anthropic.
