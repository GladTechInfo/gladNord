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

### One command (everything, including fonts)

```sh
curl -fsSL https://raw.githubusercontent.com/GladTechInfo/gladNord/main/install.sh | bash
# or, where curl is missing:
wget -qO- https://raw.githubusercontent.com/GladTechInfo/gladNord/main/install.sh | bash
```

For your user only, no sudo. It installs Papirus, the Oreo grey cursors, the Nordic bluish colour scheme, the
Nordic window decoration, the five panel widgets and the Vallpaper plugin from the KDE Store (checking the
store's MD5 sums), the NotoSans/NotoMono Nerd Fonts from the Nerd Fonts release, then gladNord, and applies
it. It asks before applying the panel layout; `--layout`, `--no-layout` and `--no-apply` skip the question.

### One click (from the KDE Store)

System Settings → Colours & Themes → Global Theme → **Get New…** → search **gladNord** → Install.
The icons, cursors, colour scheme, window decoration, widgets and wallpaper plugin are installed with it.
Only the fonts are not on the KDE Store: install
[Noto Nerd Fonts](https://www.nerdfonts.com) yourself, or use the command above.

Then apply gladNord; tick **Desktop and window layout** for the panels, leave it unticked to change only the look.

### Components

| Part | Source |
|---|---|
| Papirus icons | [KDE Store 1166289](https://store.kde.org/p/1166289) · [GitHub](https://github.com/PapirusDevelopmentTeam/papirus-icon-theme) |
| Oreo grey cursors | [KDE Store 1360254](https://store.kde.org/p/1360254) · [GitHub](https://github.com/varlesh/oreo-cursors) |
| Nordic bluish colour scheme | [KDE Store 1801631](https://store.kde.org/p/1801631) · [GitHub](https://github.com/EliverLara/Nordic) |
| Nordic window decoration | [KDE Store 1326274](https://store.kde.org/p/1326274) |
| Noto Nerd Fonts | [Nerd Fonts](https://www.nerdfonts.com) |

### Extra widgets

Installed by both methods above. Copies are also in
[`info.gladtech.gladnord/contents/extras`](info.gladtech.gladnord/contents/extras) with a README:

| Widget | Licence | Store |
|---|---|---|
| [Andromeda Launcher](https://github.com/EliverLara/AndromedaLauncher) | GPL-2.0 | [2144212](https://store.kde.org/p/2144212) |
| [Fancy Tasks NG](https://github.com/daydve/FancyTasksNG) | GPL-3.0+ | [2350434](https://store.kde.org/p/2350434) |
| [Panel Colorizer](https://github.com/luisbocanegra/plasma-panel-colorizer) | GPL-3.0 | [2130967](https://store.kde.org/p/2130967) |
| [Netspeed Widget](https://github.com/dfaust/plasma-applet-netspeed-widget) | GPL-2 | [2136505](https://store.kde.org/p/2136505) |
| [Advanced Weather Widget](https://github.com/pnedyalkov91/advanced-weather-widget) | GPL-2.0+ | [2349879](https://store.kde.org/p/2349879) |
| Vallpaper (wallpaper plugin) | GPL-2.0+ | [1197828](https://store.kde.org/p/1197828) |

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
