<p align="center"><img src="screenshots/gladNord-logo.png" width="128" alt="gladNord logo"></p>

# gladNord

A dark Nord-style **global theme for KDE Plasma 6**, with an optional complete desktop and panel layout.

![gladNord desktop](screenshots/gladNord-desktop.png)

## What it sets

| Part | Value |
|---|---|
| Colours | Nordic bluish (`nordicbluish`) |
| Window decoration | Nordic (Aurorae) |
| Application style | Breeze |
| Plasma style | Breeze (default) |
| Icons | Papirus |
| Cursors | Oreo grey (`oreo_grey_cursors`, size 32) |
| Fonts | NotoSans Nerd Font 12, NotoMono Nerd Font Mono 12 |
| Window switcher | Thumbnail grid |
| Layout (optional) | One top panel and three bottom panels (made for three screens) with launcher, task manager, system monitors, network speed, weather, clock and system tray |

## Install

1. Install the parts the theme names (a global theme cannot install them itself):
   - [Papirus icons](https://github.com/PapirusDevelopmentTeam/papirus-icon-theme)
   - [Oreo cursors](https://github.com/varlesh/oreo-cursors)
   - [Nordic](https://github.com/EliverLara/Nordic): colour scheme `nordicbluish` and the Aurorae window decoration
   - [Noto Nerd Fonts](https://www.nerdfonts.com)
2. Install the theme:
   ```sh
   kpackagetool6 --type Plasma/LookAndFeel --install info.gladtech.gladnord
   ```
   or get it from the KDE Store (System Settings → Colours & Themes → Global Theme → Get New…).
3. For the layout, install the extra widgets first (see below), then apply gladNord in
   System Settings → Colours & Themes → Global Theme and tick **Desktop and window layout**.
   Leave it unticked to change only the look.

### Extra widgets

Copies are in [`info.gladtech.gladnord/contents/extras`](info.gladtech.gladnord/contents/extras) with a README.
Plasma does not install them from a global theme; copy them by hand or get them from their authors:

| Widget | Licence | Install to |
|---|---|---|
| [Andromeda Launcher](https://github.com/EliverLara/AndromedaLauncher) | GPL-2.0 | `~/.local/share/plasma/plasmoids/` |
| [Fancy Tasks NG](https://github.com/daydve/FancyTasksNG) | GPL-3.0+ | `~/.local/share/plasma/plasmoids/` |
| [Panel Colorizer](https://github.com/luisbocanegra/plasma-panel-colorizer) | GPL-3.0 | `~/.local/share/plasma/plasmoids/` |
| [Netspeed Widget](https://github.com/dfaust/plasma-applet-netspeed-widget) | GPL-2 | `~/.local/share/plasma/plasmoids/` |
| [Advanced Weather Widget](https://github.com/pnedyalkov91/advanced-weather-widget) | GPL-2.0+ | `~/.local/share/plasma/plasmoids/` |
| Vallpaper (wallpaper plugin) | GPL-2.0+ | `~/.local/share/plasma/wallpapers/` |

## Notes

- The wallpaper is not included. The layout uses `~/Pictures/Wallpapers/gladNord.png`; put any image you like there.
- The weather widgets start on Oslo and Stockholm; set your own places in their settings.
- Applying the layout replaces your current panels and widgets.

## Screenshots

| Konsole | Dolphin |
|---|---|
| ![Konsole](screenshots/gladNord-konsole.png) | ![Dolphin](screenshots/gladNord-dolphin.png) |
| **Krusader** | **Shelly** |
| ![Krusader](screenshots/gladNord-krusader.png) | ![Shelly](screenshots/gladNord-shelly.png) |

## Credits and licence

All credit for the components goes to their authors: Nordic by Eliver Lara, Papirus by the Papirus Development
Team, Oreo cursors by varlesh, Nerd Fonts by Ryan L McIntyre and contributors, and the widget authors listed above.
Bundled widgets keep their own licences.

gladNord itself (the settings and the layout) is © GladTech.Info, licensed under the
[GNU General Public License v3.0 or later](LICENSE).
