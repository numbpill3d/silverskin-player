# Silverskin Player — Skin-Window Media Player Widget

A tiny 2000s-style skin window that controls whatever is playing: big time readout, scrolling title, seek bar and round transport knobs.

![screenshot-1-widget.png](screenshots/screenshot-1-widget.png)

![animated preview](screenshots/screenshot-2-animated.gif)

Part of **[Silverskin](https://github.com/numbpill3d/silverskin)**, an early-2000s white-skin suite for KDE Plasma 6.

A media player widget for your desktop or panel that looks like an old skinned player. It controls whatever is playing through MPRIS, including Spotify, Elisa, VLC, mpv, Firefox, Chrome and most other players.

ON THE DESKTOP
  • Black display: a big elapsed-time readout with the track length, and a scrolling title (it scrolls only when the title is too long to fit) with the artist underneath.
  • PLAY / PAUSE / IDLE status and a row of bouncing level bars while music plays. The bars are decoration, not a real spectrum.
  • A hairline seek bar with a round knob; click anywhere on it to jump.
  • Round glossy previous, play/pause and next knobs.

IN THE PANEL
  • A slim black pill with a play/pause disc and the scrolling "Title • Artist". Click the pill to open the full player.

The tooltip shows the track and artist.

Uses Plasma's own media-player backend (the same one as the built-in Media Player widget), so no extra packages are needed.

Tested on Plasma 6.8 (Wayland, Arch Linux). Made for Plasma 6; it will not load on Plasma 5.

## Install

Right-click the desktop or panel → Add Widgets… → Get New Widgets… → Download New Plasma Widgets → "Silverskin Player".
By hand: kpackagetool6 -t Plasma/Applet -i silverskin-player-1.0.tar.gz, then add it from Add Widgets.

Release archive: see [Releases](https://github.com/numbpill3d/silverskin-player/releases).

## More screenshots

![screenshot-2-animated.gif](screenshots/screenshot-2-animated.gif)
![screenshot-3-on-the-desktop.png](screenshots/screenshot-3-on-the-desktop.png)
![screenshot-4-in-the-panel.png](screenshots/screenshot-4-in-the-panel.png)
![screenshot-5-with-the-suite.png](screenshots/screenshot-5-with-the-suite.png)

## The Silverskin Suite

Every part is its own upload, so you can take the whole look or just the pieces you like.
  • Global Theme ........ https://github.com/numbpill3d/silverskin-global
  • Plasma Style ........ https://github.com/numbpill3d/silverskin-plasma
  • Window Decorations .. https://github.com/numbpill3d/silverskin-aurorae
  • Colors .............. https://github.com/numbpill3d/silverskin-colors
  • Kvantum ............. https://github.com/numbpill3d/silverskin-kvantum
  • Icons ............... https://github.com/numbpill3d/silverskin-icons
  • Cursors ............. https://github.com/numbpill3d/silverskin-cursors
  • Login Screen (SDDM) . https://github.com/numbpill3d/silverskin-sddm
  • Splash Screen ....... https://github.com/numbpill3d/silverskin-splash
  • Konsole and kitty ... https://github.com/numbpill3d/silverskin-terminal
  • Wallpaper ........... https://github.com/numbpill3d/silverskin-wallpaper
  • Player widget ....... https://github.com/numbpill3d/silverskin-player
  • Meter widget ........ https://github.com/numbpill3d/silverskin-meter
  • Boot splash ......... https://github.com/numbpill3d/silverskin-plymouth
Everything, plus matching vim, btop, Halloy and Spotify (spicetify) skins and the build scripts: https://github.com/numbpill3d/silverskin

## Changelog

- 1.0: first release.

## License

GPL-3.0-or-later. Made by splicer scorn (voidrane).
