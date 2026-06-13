# Niri + Noctalia dotfiles

Full CachyOS/Niri setup with Noctalia Shell as the shell layer: bar, launcher, clipboard UI, notifications, lock screen, session menu, wallpaper UI, video wallpaper plugin, wallcards, plugins and widgets.

## Install

```bash
./install.sh
```

Then log out and choose the `Niri` session.

## Video wallpapers

Put videos in:

```bash
~/videos/wallpapers
```

On first Niri start, `video-wallpaper-start` picks the first video file and saves it as:

```bash
~/videos/wallpapers/.current
```

Change the current video:

```bash
video-wallpaper-set ~/videos/wallpapers/file.mp4
```

In Noctalia, enable `Video Wallpaper` and `Wallcards` in `Settings -> Plugins`. Use the Qt6 Multimedia backend. No external wallpaper daemon is used.

## CAVA

`cava` is installed and configured at:

```bash
~/.config/cava/config
```

Terminal visualizer:

```bash
cava
```

For a panel visualizer, use Noctalia's plugin manager:

```text
Noctalia Settings -> Plugins -> install/enable MiniMedia or audio visualizer -> Settings -> Bar -> add widget
```

## Plugins

Read:

```bash
less NOCTALIA_PLUGINS.md
noctalia-widgets-guide
```

## File manager

The keybind `Mod+E` tries:

```text
dolphin -> nemo -> yazi
```

Recommended GUI choice: Dolphin. It is heavier than Thunar, but more functional: tabs, split view, network locations, previews, search and service actions.

## Important binds

```text
Mod+T / Mod+Return     terminal
Alt+Space / Mod+D      Noctalia launcher
Mod+V                  Noctalia clipboard
Mod+Shift+V            Clipper plugin
Mod+Ctrl+V             selection to Clipper NoteCard
Mod+Ctrl+/             Keybind Cheatsheet
Mod+Alt+C              Weekly Calendar
Mod+W                  random video wallpaper
Mod+Shift+W            Wallcards
Mod+Alt+W              Video Wallpaper panel
Mod+Alt+L              Noctalia lock screen
Mod+Shift+L            Noctalia session menu
Mod+Comma              Noctalia settings
Mod+Ctrl+Space         Noctalia control center
Print                  area screenshot
Ctrl+Print             output screenshot
Alt+Print              active/window screenshot
```
