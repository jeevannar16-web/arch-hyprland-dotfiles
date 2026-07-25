# 🎬 Media & Screen Tools — Complete Guide

> Everything you need to capture, record, share, annotate, and beautify your screen.
> Tools marked with ★ are the ones this dotfiles repo uses.

---

## 📖 How to Read This Guide

Each tool has the same structure:

| Field     | Meaning                                       |
| --------- | --------------------------------------------- |
| **What**  | What the tool does                            |
| **Why**   | Why you'd choose it over alternatives         |
| **When**  | When to reach for this tool                   |
| **How**   | The actual commands to run                    |
| **Looks** | What the UI / interaction looks like          |
| **Ref**   | Official documentation link                  |

---

## 1. 📸 Screenshot Tools

Take screenshots of your screen, a window, or a region.

```
┌─────────────────────────────────────────────────────────┐
│                    SCREENSHOT FLOW                       │
│                                                         │
│   Press keybind → Pick mode → Select area → Screenshot  │
│                                                         │
│   grim (full)          grim + slurp (region)            │
│   ┌──────────┐         ┌──────────┐                     │
│   │ Entire   │  or     │ ┌─slurp─┐│                     │
│   │ screen   │         │ │select ││                     │
│   │ captured │         │ └───────┘│                     │
│   └──────────┘         └──────────┘                     │
└─────────────────────────────────────────────────────────┘
```

### ★ grim + slurp (Current — Wayland Native)

- **What:** `grim` captures screenshots. `slurp` lets you select a region with your mouse. Together, they're the standard Wayland screenshot combo.
- **Why:** Minimal, fast, zero GUI dependencies. Every other Wayland screenshot tool builds on these two.
- **When:** Quick screenshots, region captures, piping into other tools.
- **How:**
  ```bash
  # Full screen → saves to current directory
  grim screenshot.png

  # Full screen → save to specific path
  grim ~/Pictures/screenshot_$(date +%s).png

  # Region select → crosshair appears, click+drag to select area
  grim -g "$(slurp)" screenshot.png

  # Pipe to clipboard (no file saved)
  grim -g "$(slurp)" - | wl-copy

  # Active window (use hyprctl to get window geometry)
  grim -g "$(hyprctl activewindow -j | jq -r '.at | join(",") + " " + .size | join(",")')" screenshot.png
  ```
- **Looks:** When you run `slurp`, your cursor turns into a **crosshair (+)**. Click and drag to draw a rectangle. The selected region highlights while everything else dims slightly. Release to capture.
- **Ref:** <https://sr.ht/~emersion/grim/> | <https://github.com/emersion/slurp>

```
  ┌──────────────────────────────────────────────────────────────────────────────┐
  │                                                                              │
  │  📊 WHY grim+slurp IS THE STANDARD                                          │
  │                                                                              │
  │  grim + slurp are the "ls and grep" of Wayland screenshots — they're        │
  │  everywhere because they do ONE thing each, and they do it perfectly.        │
  │                                                                              │
  │   • grim → captures a rectangle of pixels (full screen by default)          │
  │   • slurp → lets you SELECT a rectangle with your mouse                     │
  │                                                                              │
  │  Every other screenshot tool is a FANCIER wrapper around this combo.        │
  │  Hyprshot is grim+slurp with Hyprland logic. Flameshot adds a GUI.          │
  │  But the foundation is always grim + slurp.                                 │
  │                                                                              │
  │  They win because:                                                           │
  │  ✅ Zero GUI dependencies — work on any setup, even headless                │
  │  ✅ Pipeable — `grim -g "$(slurp)" - | wl-copy` (no files)                 │
  │  ✅ Composable — combine with hyprctl, jq, swappy, tesseract               │
  │  ✅ Minimal — tiny binaries, <5MB each                                     │
  │                                                                              │
  │  The Wayland ecosystem design philosophy: small tools that chain together.  │
  │                                                                              │
  └──────────────────────────────────────────────────────────────────────────────┘
```

### Hyprshot

- **What:** Screenshot tool built specifically for Hyprland. Has modes for full screen, active window, region, and workspace.
- **Why:** Easiest to set up with Hyprland keybinds. Understands Hyprland's window layout natively.
- **When:** You want Hyprland-specific modes (active window, focused monitor) without scripting `grim` yourself.
- **How:**
  ```bash
  # Region select
  hyprshot -m region

  # Active window
  hyprshot -m window

  # Full screen
  hyprshot -m output

  # Save to specific directory
  hyprshot -m region --output-path ~/Pictures/Screenshots/
  ```
- **Looks:** Similar to `grim + slurp` — crosshair cursor for region mode, or it highlights the focused window for window mode.
- **Ref:** <https://github.com/Horus645/hyprshot>

### Flameshot

- **What:** GUI screenshot tool with a built-in annotation editor. Works on both X11 and Wayland (via XWayland compatibility layer).
- **Why:** You want to annotate immediately — draw arrows, add text, blur sensitive info — all in one step.
- **When:** Sharing screenshots with others where you need to highlight, circle, or redact things.
- **How:**
  ```bash
  # Opens GUI for region selection + annotation
  flameshot gui

  # Launch with full screen
  flameshot full
  ```
- **Looks:** After selecting a region, a **toolbar appears** at the bottom with icons for:
  ```
  ┌─────────────────────────────────────────────────┐
  │  [←] [→] [Pen] [Line] [Arrow] [Rect] [Circle]  │
  │  [Text] [Blur] [Pixelate] [Undo] [Save] [Copy] │
  └─────────────────────────────────────────────────┘
  ```
  Draw directly on the screenshot, then save or copy.
- **Ref:** <https://flameshot.org>

### Spectacle

- **What:** KDE's official screenshot tool. Full GUI with delay, modes, and annotation.
- **Why:** If you already use KDE apps (Dolphin, Kate, etc.) and want visual consistency.
- **When:** You prefer a polished GUI over CLI tools.
- **How:**
  ```bash
  # Open Spectacle GUI
  spectacle

  # Capture area (opens selection tool)
  spectacle --area
  ```
- **Looks:** A clean KDE dialog with tabs for Capture, Annotations, and Save settings. Has a timer option, clipboard integration, and annotation tools.
- **Ref:** <https://apps.kde.org/spectacle/>

---

## 2. 🖍️ Screenshot Annotation

Edit and mark up screenshots after capturing them.

### ★ Swappy (Current)

- **What:** Wayland-native screenshot annotation tool. Takes an image as input, lets you draw on it, then saves or copies.
- **Why:** Lightweight, fast, designed for the `grim | swappy` pipe workflow.
- **When:** After taking a screenshot with `grim`, you want to quickly add arrows, text, or highlights.
- **How:**
  ```bash
  # Pipe grim output into swappy
  grim -g "$(slurp)" - | swappy -f -

  # Annotate an existing image file
  swappy -f ~/Pictures/screenshot.png
  ```
- **Looks:** A full-window editor with the screenshot in the center and a **toolbar on the left side**:
  ```
  ┌────┬──────────────────────────────┐
  │ 🖊️ │                              │
  │ ── │     Screenshot displayed     │
  │ →  │     here — draw on it        │
  │ A  │                              │
  │ 🟥 │                              │
  │ ⬜ │                              │
  ├────┤                              │
  │💾  │                              │
  │📋  │                              │
  └────┴──────────────────────────────┘
  ```
  Tools: freehand draw, arrow, text, rectangle, circle, line, highlight. Save (💾) or copy to clipboard (📋).
- **Config:** `~/.config/swappy/config` — set save directory, default paint tool, etc.
  ```ini
  [Default]
  save_dir=$HOME/Pictures/Screenshots
  save_filename_format=%Y-%m-%d-%H-%M-%S.png
  ```
- **Ref:** <https://github.com/jtheoof/swappy>

### Flameshot (Annotation Built-in)

- Already covered above — annotation is built into the capture flow. No separate tool needed.

---

## 3. 🎥 Screen Recording

Record your screen to video files or stream live.

```
┌─────────────────────────────────────────────────────────────┐
│                  RECORDING DECISION TREE                     │
│                                                             │
│   Need to record screen?                                    │
│   │                                                         │
│   ├── Quick recording (CLI)?                                │
│   │   └── wf-recorder ★                                     │
│   │       `wf-recorder -g "$(slurp)" output.mp4`           │
│   │                                                         │
│   ├── Professional / streaming?                             │
│   │   └── OBS Studio                                        │
│   │       Multiple sources, scenes, Twitch/YouTube          │
│   │                                                         │
│   └── Hardware-accelerated (GPU encode)?                    │
│       └── GPU Screen Recorder                               │
│           Lower CPU usage, good for gaming                  │
└─────────────────────────────────────────────────────────────┘
```

### ★ wf-recorder (Current — Wayland Native)

- **What:** Simple command-line screen recorder for Wayland. Records video (and optionally audio) from your screen.
- **Why:** Minimal, no GUI needed, works with any Wayland compositor. Perfect for quick recordings.
- **When:** Quick screen recordings, bug reports, tutorials.
- **How:**
  ```bash
  # Record full screen (Ctrl+C to stop)
  wf-recorder

  # Record a region (slurp selector appears)
  wf-recorder -g "$(slurp)"

  # Record with audio (PipeWire/PulseAudio)
  wf-recorder --audio

  # Record to a specific file
  wf-recorder -f ~/Videos/recording_$(date +%s).mp4

  # Record with specific codec
  wf-recorder -c libx264 -c rgb

  # List available audio sources
  pw-record --list-targets
  ```
- **Looks:** No visible UI — recording starts immediately. A small indicator may appear in your status bar (Waybar/mako notification) if you've set one up. Press **Ctrl+C** in the terminal to stop.
- **Ref:** <https://github.com/ammen99/wf-recorder>

### OBS Studio

- **What:** Full-featured open-source streaming and recording suite. Supports multiple video/audio sources, scenes, transitions, overlays.
- **Why:** You need scene switching, multiple camera angles, screen + webcam, streaming to Twitch/YouTube, or professional-quality output.
- **When:** Streaming, recording tutorials with webcam, complex multi-source recordings.
- **How:**
  ```bash
  # Launch OBS
  obs

  # Launch with a specific profile
  obs --profile "MyProfile"
  ```
- **Looks:** A large window divided into panels:
  ```
  ┌──────────────────┬──────────────────────┐
  │  Scenes          │  Preview / Program    │
  │  ┌────────────┐  │  ┌──────────────────┐ │
  │  │ Scene 1   ◀├──┤  │                  │ │
  │  │ Scene 2   │  │  │  Your composed    │ │
  │  │ Scene 3   │  │  │  scene appears    │ │
  │  └────────────┘  │  │  here            │ │
  ├──────────────────┤  │                  │ │
  │  Sources         │  └──────────────────┘ │
  │  ┌────────────┐  ├──────────────────────┤
  │  │ Screen    │  │  Audio Mixer          │
  │  │ Webcam    │  │  ████░░░░ Microphone  │
  │  │ Image     │  │  ██████░░ Desktop     │
  │  └────────────┘  ├──────────────────────┤
  │                  │  Controls             │
  │                  │  [Start Recording]    │
  │                  │  [Start Streaming]    │
  └──────────────────┴──────────────────────┘
  ```
- **Ref:** <https://obsproject.com>

### GPU Screen Recorder

- **What:** Hardware-accelerated screen recorder that uses your GPU's encoder (NVENC, VA-API, etc.) instead of CPU.
- **Why:** Much lower CPU usage during recording — great for recording games or resource-heavy applications.
- **When:** Recording gameplay, recording while running heavy applications, when `wf-recorder` causes lag.
- **How:**
  ```bash
  # Record full screen
  gpu-screen-recorder -w screen -f 60 -o ~/Videos/output.mp4

  # Record a region
  gpu-screen-recorder -w "$(slurp)" -f 60 -o ~/Videos/output.mp4

  # Record with audio
  gpu-screen-recorder -w screen -f 60 -a default_output -o ~/Videos/output.mp4
  ```
- **Looks:** No visible GUI by default (CLI only). Some distros provide a tray icon version. Recording is indicated by a terminal message.
- **Ref:** <https://git.dec05eba.com/gpu-screen-recorder/>

---

## 4. 📡 Screen Sharing

Let apps like Zoom, Discord, and Google Meet share your screen.

### ★ xdg-desktop-portal-hyprland (Required)

- **What:** A "portal" that sits between your Wayland compositor (Hyprland) and apps that want to share your screen. Without it, screen sharing simply does not work.
- **Why:** Flatpak apps, Chromium-based browsers, and Electron apps (Discord, Slack, Teams) use the XDG Desktop Portal API to request screen sharing. Hyprland needs this specific portal implementation.
- **When:** Always. This should be installed and running in the background on any Hyprland system.
- **How:**
  ```bash
  # Install
  sudo pacman -S xdg-desktop-portal-hyprland

  # It starts automatically via the Hyprland exec rule.
  # Verify it's running:
  systemctl --user status xdg-desktop-portal-hyprland

  # Test screen sharing in your browser:
  #   1. Open https://screen.camera/
  #   2. Click "Start Sharing"
  #   3. A portal dialog should appear asking you to pick a screen/window
  ```
- **Looks:** When an app requests screen sharing, a **system dialog pops up** asking:
  ```
  ┌──────────────────────────────────────────┐
  │  📡 Share Screen                          │
  │                                          │
  │  Choose what to share:                   │
  │                                          │
  │  ┌──────────┐  ┌──────────┐              │
  │  │ Screen 1 │  │ Screen 2 │              │
  │  │  ┌────┐  │  │  ┌────┐  │              │
  │  │  │ 🖥️ │  │  │  │ 🖥️ │  │              │
  │  │  └────┘  │  │  └────┘  │              │
  │  └──────────┘  └──────────┘              │
  │                                          │
  │  ┌──────────────────┐                    │
  │  │ Window: Firefox  │                    │
  │  └──────────────────┘                    │
  │                                          │
  │            [ Share ]  [ Cancel ]         │
  └──────────────────────────────────────────┘
  ```
  Click on the screen or window you want to share, then click "Share".
- **Ref:** <https://github.com/hyprwm/xdg-desktop-portal-hyprland>

### ★ PipeWire (The Foundation)

- **What:** A multimedia server for Linux. Handles audio routing AND video (screen capture, camera) under the hood. Replaces the old PulseAudio + JACK + separate screen capture tools.
- **Why:** Every screen sharing and recording tool on this page depends on PipeWire. It's the backbone that makes `grim`, `wf-recorder`, OBS, and screen sharing work.
- **When:** Always running in the background. You don't interact with it directly — other tools do.
- **How:**
  ```bash
  # Check PipeWire is running
  pw-cli info 0

  # List audio devices
  wpctl status

  # List video devices
  pw-dump | jq '.[0].info.props | {node.name, media.class}'
  ```
- **Looks:** No visible UI — it runs as a background service. Your audio tray icon and screen sharing dialogs communicate through it.
- **Ref:** <https://pipewire.org>

---

## 5. 🖼️ Wallpaper Tools

Set and manage your desktop wallpaper.

### ★ Hyprpaper (Current — Hyprland Native)

- **What:** The official wallpaper daemon for Hyprland. Loads wallpapers in the background and can switch between them instantly.
- **Why:** Native to Hyprland, minimal resource usage, instant switching, supports multi-monitor.
- **When:** You want a static wallpaper that loads fast and uses almost no RAM.
- **How:**
  ```bash
  # Switch wallpaper at runtime (no restart needed)
  hyprctl hyprpaper wallpaper "eDP-1,~/Pictures/Wallpapers/mountains.jpg"

  # For multi-monitor, set each:
  hyprctl hyprpaper wallpaper "eDP-1,~/Pictures/Wallpapers/a.jpg"
  hyprctl hyprpaper wallpaper "HDMI-A-1,~/Pictures/Wallpapers/b.jpg"
  ```
  **Config** (`~/.config/hypr/hyprpaper.conf`):
  ```ini
  preload = ~/Pictures/Wallpapers/mountains.jpg
  preload = ~/Pictures/Wallpapers/ocean.jpg

  wallpaper = eDP-1, ~/Pictures/Wallpapers/mountains.jpg
  wallpaper = HDMI-A-1, ~/Pictures/Wallpapers/ocean.jpg

  # Splash screen on startup (set to false to disable)
  splash = false
  ```
- **Looks:** No visible UI — wallpaper appears instantly behind your windows. No transition animation, just an instant swap.
- **Ref:** <https://github.com/hyprwm/hyprpaper>

### swww (Animated Transitions)

- **What:** A wallpaper daemon that supports smooth animated transitions between wallpapers (fade, grow, wave, etc.).
- **Why:** You want smooth fade/wipe animations when changing wallpapers instead of instant swaps.
- **When:** When you use a random wallpaper script and want a polished transition effect.
- **How:**
  ```bash
  # Start the daemon (usually in your Hyprland config)
  swww-daemon &

  # Set wallpaper with default transition
  swww img ~/Pictures/Wallpapers/mountains.jpg

  # Set with specific transition
  swww img ~/Pictures/Wallpapers/ocean.jpg --transition-type fade --transition-duration 2

  # Available transitions: simple, fade, grow, wave, wipe, center, outer, any
  swww img ~/Pictures/Wallpapers/fire.jpg --transition-type wave --transition-duration 3

  # Random wallpaper with random transition
  swww img "$(ls ~/Pictures/Wallpapers/*.{jpg,png} | shuf -n 1)" \
    --transition-type $(shuf -e fade grow wave wipe -n 1) \
    --transition-duration 2
  ```
- **Looks:** When switching wallpapers, the old image smoothly **fades out** while the new one fades in. Transitions last 1-3 seconds. No UI — just the animated background.
- **Ref:** <https://github.com/Horus645/swww>

### mpvpaper (Video Wallpapers)

- **What:** Plays video files (MP4, WebM, GIF) as your desktop wallpaper using mpv.
- **Why:** You want an animated/moving wallpaper — looping video as your background.
- **When:** Aesthetic setups, demo machines, when a static image isn't enough.
- **How:**
  ```bash
  # Play a video as wallpaper on a specific monitor
  mpvpaper eDP-1 ~/Videos/ambient.mp4

  # Loop a video
  mpvpaper -o "loop-file" eDP-1 ~/Videos/waves.mp4

  # Play a GIF as wallpaper
  mpvpaper eDP-1 ~/Pictures/animated.gif

  # Stop (kill the process)
  killall mpvpaper
  ```
- **Looks:** Your chosen video plays on a continuous loop behind all your windows, like a living wallpaper. No visible controls — it just plays silently in the background.
- **Ref:** <https://github.com/GhostNaN/mpvpaper>

### Hyprland Wallpaper (Built-in)

- **What:** Hyprland has a basic wallpaper setting built into its config, no extra daemon needed.
- **Why:** Simplest possible setup — one line in `hyprland.conf`, no extra process.
- **When:** You just want a single static wallpaper and don't need switching or transitions.
- **How:**
  ```ini
  # In ~/.config/hypr/hyprland.conf
  wallpaper = ~/Pictures/Wallpapers/mountains.jpg
  ```
- **Looks:** Instant static wallpaper. No switching capability — change it by editing the config and reloading Hyprland.

---

## 6. 🔒 Lock Screen

Lock your screen when you step away.

```
┌────────────────────────────────────────────────────────┐
│              LOCK SCREEN COMPARISON                     │
│                                                        │
│  Hyprlock ★         Swaylock          Waylock          │
│  ┌──────────┐       ┌──────────┐      ┌──────────┐    │
│  │ ┌──────┐ │       │ ┌──────┐ │      │ ┌──────┐ │    │
│  │ │Blur  │ │       │ │Plain │ │      │ │Plain │ │    │
│  │ │image │ │       │ │color │ │      │ │color │ │    │
│  │ └──────┘ │       │ └──────┘ │      │ └──────┘ │    │
│  │  ──────  │       │  ──────  │      │          │    │
│  │ 🔑 ____  │       │ 🔑 ____ │      │ 🔑 ____ │    │
│  └──────────┘       └──────────┘      └──────────┘    │
│  Fancy/blur          Stable/plain      Minimal/CLI     │
└────────────────────────────────────────────────────────┘
```

### ★ Hyprlock (Current — Hyprland Native)

- **What:** The official lock screen for Hyprland. Highly configurable with blur, gradients, images, clock, and custom layout.
- **Why:** Matches Hyprland's config style, supports blur effects behind the lock screen, custom fonts, gradients, and input fields — all configurable.
- **When:** Locking your screen (Super+L). It's your daily lock screen.
- **How:**
  ```bash
  # Lock the screen
  hyprlock

  # Lock and immediately suspend (for laptops)
  hyprlock && sleep 1 && systemctl suspend
  ```
  **Config** (`~/.config/hypr/hyprlock.conf`):
  ```ini
  background {
      monitor =
      path = ~/Pictures/Wallpapers/lock-bg.jpg
      blur_passes = 3
      blur_size = 8
      brightness = 0.6
  }

  input-field {
      monitor =
      size = 300, 50
      outline_thickness = 2
      dots_size = 0.33
      dots_spacing = 0.2
      dots_center = true
      fade_on_empty = false
      placeholder_text = <span foreground="##cdd6f4">Password...</span>
      hide_input = false
      position = 0, -120
      halign = center
      valign = center
  }

  label {
      monitor =
      text = cmd[update:1000] echo "$(date +"%I:%M %p")"
      font_size = 48
      position = 0, 80
      halign = center
      valign = center
  }
  ```
- **Looks:**
  ```
  ┌──────────────────────────────────────────┐
  │                                          │
  │     🌄  (blurred wallpaper image)        │
  │                                          │
  │              10:45 PM                    │
  │                                          │
  │          ───────────────                 │
  │          🔑 ••••••••                     │
  │          ───────────────                 │
  │                                          │
  │     Type password + Enter to unlock      │
  └──────────────────────────────────────────┘
  ```
- **Ref:** <https://github.com/hyprwm/hyprlock>

### Swaylock

- **What:** Lock screen for Sway (works on any Wayland compositor). Stable, well-tested, plain design.
- **Why:** Battle-tested and reliable. If you don't need fancy blur/effects, this just works.
- **When:** You want something that definitely won't break. Popular in the Wayland ecosystem.
- **How:**
  ```bash
  swaylock

  # With a custom image
  swaylock -i ~/Pictures/Wallpapers/lock-bg.jpg

  # With blur
  swaylock -f -e -l -i ~/Pictures/Wallpapers/lock-bg.jpg
  ```
- **Looks:** A solid color or image background with a centered password prompt. Clean and functional — no frills.
- **Ref:** <https://github.com/swaywm/swaylock>

### Waylock

- **What:** Minimal, no-frills lock screen for Wayland. Focused on security and simplicity.
- **Why:** Maximum security, minimal attack surface. No unnecessary features.
- **When:** Security-focused setups, or if you want the absolute minimum.
- **How:**
  ```bash
  waylock
  ```
- **Looks:** Solid color background with a password prompt. No blur, no clock, no images — just a password field.
- **Ref:** <https://gitlab.com/why-not-try/waylock>

---

## 7. 📋 Clipboard Manager

Remember everything you copy — text, images, and more.

### ★ cliphist (Current)

- **What:** Wayland-native clipboard manager that stores a history of everything you copy (text AND images). Integrates with `wl-copy` and fuzzel/fuzzel for selection.
- **Why:** Remembers copied text and images, searchable with fuzzy finder, Wayland-native.
- **When:** You copy something, then want to paste it later. Ctrl+V only pastes the last thing — cliphist remembers everything.
- **How:**
  ```bash
  # Copy something to clipboard first
  echo "hello world" | wl-copy

  # List clipboard history
  cliphist list

  # Interactive selection (fuzzy search)
  cliphist list | fuzzel --dmenu | cliphist decode | wl-copy

  # With rofi instead of fuzzel
  cliphist list | rofi -dmenu | cliphist decode | wl-copy

  # Clear clipboard history
  cliphist delete
  ```
  **Keybind:** `Super + V` opens the clipboard history picker (defined in your Hyprland config).
- **Looks:**
  ```
  ┌──────────────────────────────────┐
  │  🔍 Search:                      │
  │  ┌────────────────────────────┐  │
  │  │ > hello world              │  │
  │  │   https://example.com/long │  │
  │  │   code snippet { x: 1 }   │  │
  │  │   [image: 1920x1080]      │  │
  │  │   Meeting notes from Mon   │  │
  │  └────────────────────────────┘  │
  │                                  │
  │  Type to filter, Enter to paste  │
  └──────────────────────────────────┘
  ```
  Start typing to filter. Press Enter to copy the selected item back to your clipboard.
- **Ref:** <https://github.com/sentriz/cliphist>

### CopyQ

- **What:** GUI clipboard manager with tabs, scripting, and advanced features. Works on X11 and Wayland (via clipboard bridge).
- **Why:** You want a full GUI with search, tabs, editing, and scripting capabilities.
- **When:** Power users who need to manage large clipboard histories, run scripts on copied text, or organize clips into tabs.
- **How:**
  ```bash
  # Launch CopyQ (runs in system tray)
  copyq
  ```
- **Looks:** A searchable GUI window with tabs and a list of copied items. Click any item to paste it. Can edit items inline, search with regex, and create custom tabs.
- **Ref:** <https://hluk.github.io/CopyQ/>

### Greenclip

- **What:** Simple, daemon-based clipboard manager for X11. Lightweight with rofi integration.
- **Why:** Very lightweight, good for minimal setups. Daemon uses almost no RAM.
- **When:** You want the simplest possible clipboard history without Wayland requirements.
- **How:**
  ```bash
  # Start the daemon
  greenclip daemon

  # Use with rofi
  greenclip print | rofi -dmenu | greenclip select
  ```
- **Looks:** No visible UI until you invoke rofi — then a simple text list appears.
- **Ref:** <https://github.com/erebe/greenclip>

---

## 8. 🔔 Notifications

Pop-up messages from apps, system events, and scripts.

### ★ mako (Current — Wayland Native)

- **What:** Lightweight, Wayland-native notification daemon. Displays pop-up notifications with customizable appearance.
- **Why:** Minimal, fast, configurable colors/borders/timing, handles notifications from all apps. The default choice for Wayland.
- **When:** Always running in the background. When an app sends a notification (new message, download complete, error), mako displays it.
- **How:**
  ```bash
  # Start mako (usually auto-started in Hyprland config)
  mako

  # Test notification
  notify-send "Hello" "This is a test notification"

  # Dismiss all notifications
  makoctl dismiss --all

  # Restore dismissed notifications
  makoctl restore
  ```
  **Config** (`~/.config/mako/config`):
  ```ini
  # Appearance
  width=300
  height=100
  border-size=2
  border-color=#89b4fa
  border-radius=10
  background-color=#1e1e2e
  text-color=#cdd6f4

  # Position
  anchor=top-right
  margin=10

  # Timing
  default-timeout=5000
  ignore-timeout=1

  # Grouping
  group-by=app-name
  max-visible=5
  ```
- **Looks:**
  ```
  ┌─────────────────────────────┐
  │  📧 Telegram                │
  │                             │
  │  John: Hey, are you free    │
  │  tomorrow?                  │
  │                             │
  │              2m ago         │
  └─────────────────────────────┘
  ```
  Notifications slide in from the corner, stack vertically, and auto-dismiss after a timeout. Click to dismiss, right-click to dismiss all from that app.
- **Ref:** <https://github.com/emersion/mako>

### dunst

- **What:** Feature-rich notification daemon. Works on both X11 and Wayland. Highly customizable with rules, actions, andurgency levels.
- **Why:** More features than mako — notification actions, inline images, progress bars, urgency-based styling.
- **When:** You want advanced notification features like per-app rules, inline images, or notification history.
- **How:**
  ```bash
  # Start dunst
  dunst

  # Test
  notify-send -u critical "Urgent!" "This is urgent"
  notify-send -i dialog-info "Info" "Normal notification"
  ```
- **Looks:** Similar to mako — pop-up notifications in a corner. Slightly more visual features (inline images, progress indicators, action buttons).
- **Ref:** <https://dunst-project.org>

### fnott

- **What:** Fast, minimal notification daemon for Wayland. Focused on speed and low resource usage.
- **Why:** Even lighter than mako. Near-zero latency for displaying notifications.
- **When:** On very low-resource machines where every bit of RAM matters.
- **How:**
  ```bash
  # Start fnott
  fnott
  ```
- **Looks:** Minimal pop-up notifications. Less styling than mako/dunst but very fast.
- **Ref:** <https://gitlab.com/dnkl/fnott>

### swaync

- **What:** GTK-based notification center with a slide-out panel showing notification history. Think of it like a phone's notification shade.
- **Why:** You want a pull-down notification center with history, not just ephemeral pop-ups.
- **When:** When you want to see old notifications you missed, similar to a phone's notification tray.
- **How:**
  ```bash
  # Start swaync
  swaync

  # Toggle notification center
  swaync-client -t

  # Close notification center
  swaync-client -C
  ```
- **Looks:** A slide-out panel (like Android/iOS notification shade) showing grouped notifications with timestamps, widgets for brightness/volume control, and a clear-all button.
  ```
  ┌──────────────────────────────┐
  │  Notification Center    ✕    │
  ├──────────────────────────────┤
  │  📧 Telegram                 │
  │  John: Hey, free tomorrow?   │
  │  ─────────────────────────── │
  │  📧 Discord                  │
  │  New message in #general    │
  │  ─────────────────────────── │
  │  ⬇️ Firefox                  │
  │  download.zip — Complete    │
  ├──────────────────────────────┤
  │  🔆 ████████░░  75%         │
  │  🔊 ██████░░░░  60%         │
  └──────────────────────────────┘
  ```
- **Ref:** <https://github.com/ErikReider/SwayNotificationCenter>

---

## 9. 🎨 Color Picker

Extract colors from anywhere on your screen.

### hyprpicker

- **What:** Hyprland-native color picker. Click anywhere on your screen to copy its hex color code.
- **Why:** Instant color extraction — one click, color copied. Works natively with Hyprland.
- **When:** Designing UIs, matching colors in CSS, picking colors from screenshots/images on screen.
- **How:**
  ```bash
  # Interactive mode — click to pick
  hyprpicker

  # Copy hex code directly to clipboard
  hyprpicker --no-fancy

  # Format options
  hyprpicker -f hex         # #ff5500
  hyprpicker -f rgb         # rgb(255, 85, 0)
  hyprpicker -f hsl         # hsl(20, 100%, 50%)
  hyprpicker -f hsv         # hsv(20, 67%, 100%)

  # Use with notify-send to show the color
  notify-send "Color" "$(hyprpicker --no-fancy)"
  ```
- **Looks:** Your cursor turns into a **magnifying glass** (zoomed-in circle showing pixels under the cursor). A small tooltip shows the hex code in real-time as you move. Click anywhere to copy the color and exit.
  ```
  ┌─────────────────┐
  │  🔍  ← magnifier│
  │  ┌───────────┐  │
  │  │ ░░▓▓▓▓░░░ │  │
  │  │ ░▓████▓░░ │  │  ← zoomed pixels
  │  │ ░░▓▓▓▓░░░ │  │
  │  └───────────┘  │
  │   #3b82f6       │  ← color code shown
  └─────────────────┘
  ```
- **Keybind:** `Super + A` (defined in your Hyprland config).
- **Ref:** <https://github.com/hyprwm/hyprpicker>

---

## 10. 🔤 OCR (Text from Screen)

Extract text from images, PDFs, or any part of your screen.

### tesseract + grim

- **What:** `grim` captures a region of your screen as an image, then `tesseract` runs OCR (Optical Character Recognition) on that image and outputs the text.
- **Why:** Quickly grab text from a video, a PDF you can't select, a screenshot, or any image on screen.
- **When:** You see text on screen that you can't copy (in a video, an image, a locked PDF, a non-selectable UI element).
- **How:**
  ```bash
  # Capture a region and OCR it
  grim -g "$(slurp)" - | tesseract stdin stdout

  # Capture and save both image and text
  grim -g "$(slurp)" /tmp/ocr_input.png && tesseract /tmp/ocr_input.png /tmp/ocr_output && cat /tmp/ocr_output.txt

  # Copy OCR result directly to clipboard
  grim -g "$(slurp)" - | tesseract stdin stdout | wl-copy

  # One-liner: screenshot → OCR → clipboard
  grim -g "$(slurp)" - | tesseract stdin stdout | wl-copy && notify-send "OCR" "Text copied to clipboard!"
  ```
  **Setup (one-time):**
  ```bash
  # Install tesseract (with English language data)
  sudo pacman -S tesseract tesseract-data-eng

  # For other languages:
  sudo pacman -S tesseract-data-jpn  # Japanese
  sudo pacman -S tesseract-data-chi-sim  # Chinese (Simplified)
  ```
- **Looks:**
  ```
  Step 1: Slurp appears (crosshair cursor)
          ┌──────────────────────────┐
          │  Select region with text  │
          │  ┌──────────┐            │
          │  │ ╔══════╗ │            │
          │  │ ║ TEXT ║ │  ← drag    │
          │  │ ║ HERE ║ │            │
          │  │ ╚══════╝ │            │
          │  └──────────┘            │
          └──────────────────────────┘

  Step 2: Text appears in terminal / clipboard
          ┌──────────────────────────┐
          │  $ grim -g "$(slurp)" -  │
          │    | tesseract stdin     │
          │    stdout                │
          │                          │
          │  TEXT                    │
          │  HERE                    │
          └──────────────────────────┘
  ```
- **Ref:** <https://github.com/tesseract-ocr/tesseract>

---

## 🏆 Quick Reference Table

| Task                    | Tool                    | Command                                         |
| ----------------------- | ----------------------- | ----------------------------------------------- |
| 📸 Screenshot (full)    | grim ★                  | `grim ~/shot.png`                               |
| 📸 Screenshot (region)  | grim + slurp ★          | `grim -g "$(slurp)" ~/shot.png`                |
| 🖍️ Annotate screenshot  | swappy ★                | `grim -g "$(slurp)" - \| swappy -f -`          |
| 🎥 Record screen        | wf-recorder ★           | `wf-recorder -g "$(slurp)" out.mp4`            |
| 📡 Screen share         | xdg-portal-hyprland ★  | Auto-running — use in browser/Discord           |
| 🖼️ Set wallpaper        | hyprpaper ★             | `hyprctl hyprpaper wallpaper "DP-1,img.jpg"`  |
| 🎞️ Video wallpaper      | mpvpaper               | `mpvpaper DP-1 ~/video.mp4`                     |
| 🔒 Lock screen          | hyprlock ★             | `hyprlock`                                      |
| 📋 Clipboard history    | cliphist ★             | `cliphist list \| fuzzel --dmenu \| ...`       |
| 🔔 Notifications        | mako ★                 | `notify-send "Title" "Body"`                    |
| 🎨 Color picker         | hyprpicker ★           | `hyprpicker`                                    |
| 🔤 OCR from screen      | tesseract + grim ★     | `grim -g "$(slurp)" - \| tesseract stdin stdout` |

---

## 🔧 Troubleshooting

### Screenshots not working?

```bash
# Check grim can access the screen
grim /tmp/test.png && echo "grim works" || echo "grim failed"

# Check slurp is installed
which slurp

# Check portal is running (needed for some apps)
ps aux | grep xdg-desktop-portal
```

### Screen sharing not working?

```bash
# Check portal is running
systemctl --user status xdg-desktop-portal-hyprland

# Restart the portal
systemctl --user restart xdg-desktop-portal-hyprland

# Check PipeWire is running
systemctl --user status pipewire pipewire-pulse
```

### Wallpaper not showing?

```bash
# Check hyprpaper is running
ps aux | grep hyprpaper

# Check file exists
ls -la ~/Pictures/Wallpapers/your-image.jpg

# Check config syntax
cat ~/.config/hypr/hyprpaper.conf
```

### Notifications not appearing?

```bash
# Check mako is running
ps aux | grep mako

# Restart mako
makoctl reload

# Test with notify-send
notify-send "Test" "Hello World"
```

### Clipboard history empty?

```bash
# Check cliphist is running (it's not a daemon — it stores to a file)
cliphist list

# Copy something first, then check again
echo "test" | wl-copy
cliphist list
```

---

> **💡 Tip:** All ★ tools are pre-configured in this dotfiles repo. Check `KEYBINDS.md` for the exact keybinds that trigger these tools.
