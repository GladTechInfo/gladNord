#!/usr/bin/env bash
#
# install.sh - install the gladNord global theme for KDE Plasma 6, with everything it uses
#
#   curl -fsSL https://raw.githubusercontent.com/GladTechInfo/gladNord/main/install.sh | bash
#   wget -qO- https://raw.githubusercontent.com/GladTechInfo/gladNord/main/install.sh | bash
#   ./install.sh [--layout | --no-layout] [--no-apply]
#
# Installs for the current user only (no sudo): Papirus icons, Oreo grey cursors, the Nordic bluish
# colour scheme, the Nordic window decoration, the five panel widgets, the Vallpaper wallpaper plugin
# (all from the KDE Store, checked against the store's MD5 sums), the NotoSans and NotoMono Nerd
# Fonts (from the Nerd Fonts release), then gladNord itself, and applies it.
#
# Options
#   --layout      also apply the desktop and panel layout (replaces your panels and widgets)
#   --no-layout   apply the look only (default when not asked interactively)
#   --no-apply    install everything but apply nothing
#
# Undo: System Settings -> Colours & Themes -> Global Theme -> pick another theme; the files this
# script added are listed at the end of its run.
#
# SPDX-License-Identifier: GPL-3.0-or-later   (c) GladTech.Info
set -euo pipefail

# ══════════════════════════════════════════════════════════════════════════════ configuration

THEME_ID="info.gladtech.gladnord"
REPO_TARBALL="https://codeload.github.com/GladTechInfo/gladNord/tar.gz/refs/heads/main"
STORE_API="https://api.kde-look.org/ocs/v1/content/data"

# KDE Store entries (the same ones gladNord's metadata.json lists as dependencies).
# "skip if found": an icon/cursor theme folder; when it already exists (system or user), no download.
#  store id   file#  kind        skip if found       name
COMPONENTS=(
  "1166289    1      icons       Papirus             Papirus icons"
  "1360254    3      cursors     oreo_grey_cursors   Oreo grey cursors"
  "1801631    1      colors      -                   Nordic bluish colour scheme"
  "1326274    1      aurorae     -                   Nordic window decoration"
  "2144212    1      applet      -                   Andromeda Launcher"
  "2350434    1      applet      -                   Fancy Tasks NG"
  "2130967    1      applet      -                   Panel Colorizer"
  "2136505    1      applet      -                   Netspeed Widget"
  "2349879    1      applet      -                   Advanced Weather Widget"
  "1197828    1      wallpaper   -                   Vallpaper wallpaper plugin"
)

# Folders searched for an existing icon/cursor theme
ICON_DIRS=(/usr/share/icons /usr/local/share/icons "$HOME/.icons" "${XDG_DATA_HOME:-$HOME/.local/share}/icons")

# Fonts: only these faces are taken from the Nerd Fonts archive
FONT_URL="https://github.com/ryanoasis/nerd-fonts/releases/download/v3.5.1/Noto.tar.xz"
FONT_FACES=(
  NotoSansNerdFont-Regular.ttf  NotoSansNerdFont-Italic.ttf  NotoSansNerdFont-Bold.ttf
  NotoSansNerdFont-BoldItalic.ttf  NotoSansNerdFont-Medium.ttf  NotoSansNerdFont-SemiBold.ttf
  NotoSansNerdFont-Light.ttf  NotoMonoNerdFontMono-Regular.ttf
)

# Where things go (per user)
DATA="${XDG_DATA_HOME:-$HOME/.local/share}"
DIR_ICONS="$DATA/icons"
DIR_COLORS="$DATA/color-schemes"
DIR_AURORAE="$DATA/aurorae/themes"
DIR_FONTS="$DATA/fonts/gladNord"
DIR_THEME="$DATA/plasma/look-and-feel"

# ══════════════════════════════════════════════════════════════════════════════ helpers

# say: one status line; warn/die: to stderr
say()  { printf '  %-28s %s\n' "$1" "$2"; }
warn() { printf 'warning: %s\n' "$*" >&2; }
die()  { printf 'error: %s\n' "$*" >&2; exit 1; }

# need: stop early when a required program is missing
need() { command -v "$1" >/dev/null 2>&1 || die "'$1' is required but not installed"; }

# fetch: download URL to a file, or to stdout with "-"; uses curl, or wget where curl is missing.
# Retries with a pause, because the KDE Store answers "429 Too Many Requests" to bursts of downloads.
fetch() {
  local url=$1 out=$2 secs=$3
  if command -v curl >/dev/null 2>&1; then
    curl -fsSL -m "$secs" --retry 5 --retry-delay 20 -o "$out" "$url"
  else
    wget -q -T "$secs" --tries=6 --waitretry=20 --retry-on-http-error=429,500,502,503,504 -O "$out" "$url"
  fi
}

# theme_present: true when an icon or cursor theme folder of that name already exists
theme_present() {
  local d
  for d in "${ICON_DIRS[@]}"; do [[ -d $d/$1 ]] && return 0; done
  return 1
}

# xml_field: read <name>value</name> from a store API reply (no XML tool needed)
xml_field() { grep -o "<$2>[^<]*" <<<"$1" | head -1 | sed "s/<$2>//; s/&amp;/\\&/g"; }

# store_fetch: download file number N of a store entry into DIR, check its MD5, print the path
store_fetch() {
  local id=$1 n=$2 dir=$3 reply url name md5
  reply=$(fetch "$STORE_API/$id" - 30) || die "store entry $id: API not reachable"
  url=$(xml_field "$reply" "downloadlink$n")
  name=$(xml_field "$reply" "downloadname$n")
  md5=$(xml_field "$reply" "downloadmd5sum$n")
  [[ -n $url && -n $name ]] || die "store entry $id has no file #$n"
  fetch "$url" "$dir/$name" 600 || die "download of $name failed"
  if [[ -n $md5 && $(md5sum <"$dir/$name" | cut -c1-32) != "$md5" ]]; then
    die "$name: MD5 does not match the store's"
  fi
  printf '%s\n' "$dir/$name"
}

# kpkg_install: install or upgrade a Plasma package (applet, wallpaper plugin) from a file
kpkg_install() {
  local type=$1 file=$2
  kpackagetool6 --type "$type" --install "$file" >/dev/null 2>&1 ||
    kpackagetool6 --type "$type" --upgrade "$file" >/dev/null 2>&1
}

# ══════════════════════════════════════════════════════════════════════════════ checks

for p in tar xz md5sum kpackagetool6 fc-cache; do need "$p"; done
command -v curl >/dev/null 2>&1 || need wget
[[ $(id -u) -ne 0 ]] || die "run this as your own user, not as root"

LAYOUT=ask APPLY=yes
for a in "$@"; do
  case $a in
    --layout)    LAYOUT=yes ;;
    --no-layout) LAYOUT=no ;;
    --no-apply)  APPLY=no ;;
    -h|--help)   sed -n '2,20p' "$0" 2>/dev/null | sed 's/^# \{0,1\}//'; exit 0 ;;
    *)           die "unknown option: $a" ;;
  esac
done

WORK=$(mktemp -d)
trap 'rm -rf "$WORK"' EXIT
mkdir -p "$DIR_ICONS" "$DIR_COLORS" "$DIR_AURORAE" "$DIR_FONTS" "$DIR_THEME"

echo "gladNord installer"
echo

# ══════════════════════════════════════════════════════════════════════════════ components

for row in "${COMPONENTS[@]}"; do
  read -r id n kind skip name <<<"$row"
  if [[ $skip != - ]] && theme_present "$skip"; then
    say "$name" "already present"
    continue
  fi
  file=$(store_fetch "$id" "$n" "$WORK")
  case $kind in
    icons|cursors) tar -xf "$file" -C "$DIR_ICONS" ;;
    colors)        cp "$file" "$DIR_COLORS/" ;;
    aurorae)       tar -xf "$file" -C "$DIR_AURORAE" ;;
    applet)        kpkg_install Plasma/Applet "$file" || die "$name: kpackagetool6 failed" ;;
    wallpaper)     kpkg_install Plasma/Wallpaper "$file" || die "$name: kpackagetool6 failed" ;;
  esac
  say "$name" "installed (store $id)"
done

# ══════════════════════════════════════════════════════════════════════════════ fonts

# (the list is read into a variable first: `fc-list | grep -q` fails under pipefail when grep stops early)
families=$(fc-list : family)
if grep -q '^NotoSans Nerd Font' <<<"$families" && grep -q '^NotoMono Nerd Font Mono' <<<"$families"; then
  say "Noto Nerd Fonts" "already present"
else
  fetch "$FONT_URL" "$WORK/Noto.tar.xz" 900 || die "font download failed"
  tar -xJf "$WORK/Noto.tar.xz" -C "$DIR_FONTS" "${FONT_FACES[@]}" || die "font archive lacks a face"
  fc-cache -f "$DIR_FONTS" >/dev/null
  say "Noto Nerd Fonts" "installed (${#FONT_FACES[@]} faces)"
fi

# ══════════════════════════════════════════════════════════════════════════════ gladNord

# From a clone, use the files next to this script; from `curl | bash`, fetch the repository.
SRC_DIR=""
if [[ -n ${BASH_SOURCE[0]:-} && -f ${BASH_SOURCE[0]} ]]; then
  SRC_DIR=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
fi
if [[ ! -d $SRC_DIR/$THEME_ID ]]; then
  fetch "$REPO_TARBALL" - 300 | tar -xz -C "$WORK" || die "could not fetch gladNord"
  SRC_DIR=$(echo "$WORK"/gladNord-*)
fi
# Copied, not installed with kpackagetool6: that would fetch the store dependencies a second time.
rm -rf "${DIR_THEME:?}/$THEME_ID"
cp -r "$SRC_DIR/$THEME_ID" "$DIR_THEME/"
rm -rf "$DIR_THEME/$THEME_ID/contents/extras"        # copies for manual installs; not needed here
say "gladNord" "installed ($DIR_THEME/$THEME_ID)"

# ══════════════════════════════════════════════════════════════════════════════ apply

if [[ $APPLY == no ]]; then
  echo; echo "Installed. Apply it in System Settings -> Colours & Themes -> Global Theme."; exit 0
fi
if ! command -v plasma-apply-lookandfeel >/dev/null || [[ -z ${DBUS_SESSION_BUS_ADDRESS:-} ]]; then
  echo; echo "Installed. No running Plasma session found: apply gladNord in System Settings ->"
  echo "Colours & Themes -> Global Theme (tick 'Desktop and window layout' for the panels)."; exit 0
fi

if [[ $LAYOUT == ask ]]; then
  LAYOUT=no
  if [[ -r /dev/tty ]]; then
    printf '\nAlso apply the gladNord panel layout? It replaces your panels and widgets. [y/N] '
    read -r reply </dev/tty || reply=""
    [[ $reply == [yY]* ]] && LAYOUT=yes
  fi
fi

args=(--apply "$THEME_ID")
[[ $LAYOUT == yes ]] && args+=(--resetLayout)
plasma-apply-lookandfeel "${args[@]}"
command -v kwriteconfig6 >/dev/null && kwriteconfig6 --file kcminputrc --group Mouse --key cursorSize 32
say "Applied" "look$([[ $LAYOUT == yes ]] && echo ' and layout')"

echo
echo "Done. Log out and back in once so every application picks up the fonts and cursor."
[[ $LAYOUT == yes ]] && echo "Wallpaper: put any image at ~/Pictures/Wallpapers/gladNord.png."
echo "Files added: $DIR_ICONS/{Papirus*,oreo_grey_cursors}, $DIR_COLORS/nordicbluish.colors,"
echo "  $DIR_AURORAE/Nordic, $DIR_FONTS, $DIR_THEME/$THEME_ID, and the widgets (kpackagetool6 --list)."
