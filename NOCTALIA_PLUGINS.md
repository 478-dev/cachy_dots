# Noctalia plugins checklist

Install plugins manually:

```text
Noctalia Settings -> Plugins -> Install -> Enable
Noctalia Settings -> Bar -> section -> Add widget
```

## Required

```text
Video Wallpaper       video wallpapers through Noctalia, backend: Qt6 Multimedia
Wallcards             wallpaper/video wallpaper picker
Clipper               clipboard history, pinned items, notes, todo integration
Keybind Cheatsheet    searchable keybind panel, reads Niri config.kdl
Todo List             todo counter, desktop widget, full todo panel
Timer                 timer and stopwatch in bar/control center
Update Count          Arch/CachyOS update counter in the bar
Weekly Calendar       weekly events panel and bar widget
MiniMedia             media controls and useful music panel
Audio Visualizer      panel visualizer, uses native PipeWire or CAVA depending on plugin
Catwalk               animated CPU-reactive bar/desktop widget
```

## Strongly Recommended

```text
World Clock           multiple timezones, useful for travel/work
Hot Corners           pointer-corner actions
Fancy Audiovisualizer desktop visualizer, better as desktop widget than bar widget
```

## Optional

```text
Home Assistant        only if you use Home Assistant; needs qt6-websockets
Assistant Panel       AI/translation panel if you want it
Notes/Notecards       if not already covered by Clipper in your version
Scratchpad            quick temporary notes or commands
Weather               if available in your plugin source and location works
```

## Suggested bar layout

```text
Left:
  workspaces
  active window
  keybind cheatsheet

Center:
  MiniMedia
  audio visualizer

Right:
  tray
  network
  volume
  battery
  update count
  timer
  clock
  Catwalk
```

## Suggested desktop widgets

```text
Todo List
Fancy Audiovisualizer
Catwalk
```

## Suggested control center widgets

```text
Clipper
Timer
Home Assistant, if used
```
