<div align="center">

# ⚡ AMBERGLOW ⚡
### Retro CRT Phosphor Rice for MangoWM & Arch Linux

[![OS](https://img.shields.io/badge/OS-Arch_Linux_%2F_CachyOS-1793d1?style=for-the-badge&logo=arch-linux&logoColor=white)](https://archlinux.org/)
[![Compositor](https://img.shields.io/badge/Compositor-MangoWM-e8952d?style=for-the-badge&logo=wayland&logoColor=white)](https://github.com/DreamMaoMao/mangowc)
[![Bar](https://img.shields.io/badge/Bar-Waybar-241d15?style=for-the-badge&logo=rust&logoColor=e8952d)](https://github.com/Alexays/Waybar)
[![Launcher](https://img.shields.io/badge/Launcher-Rofi_Wayland-e8952d?style=for-the-badge&logo=gnome-terminal&logoColor=white)](https://github.com/lbonn/rofi)
[![Font](https://img.shields.io/badge/Font-DepartureMono_Nerd_Font-e0d4b0?style=for-the-badge&logo=terminal&logoColor=1a150f)](https://departuremono.com/)

<br>

<img src="screenshots/rofi-launcher.png" alt="Amberglow Rice Preview — Rofi Launcher & Waybar" width="960px" style="border: 2px solid #e8952d; border-radius: 4px;" />

<br>

*Warm amber phosphor glow • Crisp zero-radius geometry • Solid CRT aesthetic • Zero emojis • Pure typography*

</div>

---

## 🌟 Highlights & Philosophy

- **Retro CRT Phosphor Palette:** Deep obsidian (`#16120c`) paired with vibrant amber (`#e8952d`), dim bronze (`#8a7d63`), and phosphor highlight (`#ffaa40`).
- **Strictly Zero Emojis:** Standardized on **DepartureMono Nerd Font** glyphs and concise retro terminal labels.
- **Audio Feedback & Synchronous OSD:** Instant sound feedback tick when adjusting volume via media keys, with a compact progress-bar OSD rendered via Mako.
- **Dedicated Audio Hub & Pavucontrol:** Instant access to Pavucontrol (`SUPER+A`) or Rofi Audio Selector (`SUPER+Shift+A`) to switch output sinks and input sources on the fly.
- **First-Class Cedilla (`ç`) on Wayland:** Full support for `us-intl` dead keys across Chromium, Brave, and Electron apps powered by Fcitx5, `.XCompose`, and Ozone Wayland IME.
- **Clean Monorepo Tracking:** Repo tracks only rice files out of `$HOME` via an explicit allowlist `.gitignore`.

---

## 🗂️ What's Included

| Path | Description |
| :--- | :--- |
| [`.config/mango/`](.config/mango/) | Compositor config: binds, window rules, monitors, autostart, per-device keyboard rules |
| [`.config/waybar/mango/`](.config/waybar/mango/) | Top bar: tags, active title, media, weather, Pac-Man update chomper, tray, notifications |
| [`.config/rofi/`](.config/rofi/) | Rofi launcher theme + 9 custom script modes (apps, run, win, calc, wifi, bt, keys, layout, audio, notif) |
| [`.config/mako/config`](.config/mako/config) | Notification daemon theme with retro amber progress bar & volume OSD widget |
| [`.config/alacritty/`](.config/alacritty/) | Alacritty terminal configuration with subtle blur transparency and Amberglow palette |
| [`.config/kitty/`](.config/kitty/) | Kitty terminal configuration with subtle blur transparency and Amberglow palette |
| [`.config/MangoHud/`](.config/MangoHud/) | MangoHud configuration ensuring overlay remains silent (`no_display=1`) for desktop apps |
| [`.config/mpv/`](.config/mpv/) | MPV media player configuration with hardware acceleration (NVDEC/VA-API) & Amberglow OSD |
| [`.config/handy/`](.config/handy/) | Handy offline speech-to-text settings template (Vulkan GPU, auto-language, Wayland paste) |
| [`.local/share/easyeffects/`](.local/share/easyeffects/) | HyperX Cloud III S Wireless B&K 5128 EasyEffects 8 DSP presets (`Music-HiFi`, `Music-Night`, `Video-Cinema`, `Call-Voice`, `Studio-Flat`, `Mic-Studio`) & autoload |
| [`.config/pipewire/`](.config/pipewire/) | PipeWire 1.6+ Hi-Fi clock (`44.1/48/88.2/96 kHz`), `quantum = 1024`, and `resample.quality = 10` |
| [`.config/wireplumber/`](.config/wireplumber/) | WirePlumber Bluetooth `SBC-XQ`/`mSBC` + HyperX anti-suspend rules (`suspend-timeout = 0`) |
| [`.config/spicetify/`](.config/spicetify/) | Spicetify config & custom **Gruvify (`Amberglow`)** Gruvbox Material Hard theme for Spotify |
| [`.config/xdg-desktop-portal-wlr/`](.config/xdg-desktop-portal-wlr/) | Wayland screen-cast portal config (`force_mod_linear=1`) for hybrid Intel/NVIDIA screen sharing |
| [`.config/environment.d/`](.config/environment.d/) | Session environment fixes (Fcitx5 input method, MangoHud crash workaround, cursor theme) |
| [`.local/bin/`](.local/bin/) | Helper scripts and wrappers (Spotify, Vesktop, Brave, Rofi, Kitty, `handy-toggle`, `install-spotify-amberglow`) |
| [`packages/`](packages/) | Complete Arch/CachyOS (`pacman.txt`) and AUR (`aur.txt`) required application lists |
| [`.local/share/applications/`](.local/share/applications/) | `.desktop` entries with baked-in Wayland flags and theme extensions |
| [`.local/share/chrome-themes/`](.local/share/chrome-themes/) | Unpacked Chromium amber theme extensions for Brave & Helium |
| [`browser-themes/`](browser-themes/) | `userChrome.css` and `user.js` for Zen Browser and LibreWolf |
| [`ly-theme/config.ini`](ly-theme/config.ini) | Themed `ly` display manager configuration |

---

## ⌨️ Keybindings

Over 90 binds defined in [`.config/mango/bind.conf`](.config/mango/bind.conf). The most notable shortcuts:

| Keybinding | Action |
| :--- | :--- |
| `SUPER + D` / `SUPER + Ctrl + Return` | **Rofi Launcher** (cycle modes with `Tab` / `Shift+Tab`) |
| `SUPER + A` | **PulseAudio Volume Control (Pavucontrol GUI)** (floating) |
| `SUPER + Shift + A` | **Rofi Audio Hub** (switch sinks, sources, HyperX EQ presets & BT codec) |
| `SUPER + Shift + E` | **HyperX DSP Tuning Menu** (Rofi Amberglow switcher for Music/Video/Call/Flat + Codec + Bypass) |
| `SUPER + Ctrl + A` | **Cycle HyperX EQ Profile** (`HI-FI` → `CINE` → `CALL` → `FLAT` with Mako OSD) |
| `SUPER + Alt + A` | **Toggle EasyEffects DSP Bypass** (instant A/B stock vs tuned comparison) |
| `SUPER + V` | **Clipboard History** (with real image thumbnail previews) |
| `SUPER + Y` | **Layout Switcher** (dynamic cycle across 14 MangoWM layouts) |
| `SUPER + Shift + Q` | **Power Menu** (Lock, Suspend, Reboot, Power Off, Log Out) |
| `SUPER + Shift + W` | **Wallpaper Picker** (interactive image thumbnail grid) |
| `SUPER + Shift + Y` | **Yazi File Manager** (dedicated dropdown scratchpad) |
| `SUPER + Shift + T` | **Kitty Terminal** (dedicated dropdown scratchpad) |
| `SUPER + E` | **Nautilus File Manager** |
| `SUPER + W` / `SUPER + B` | **Brave Browser** (pre-loaded with Amberglow theme) |
| `SUPER + O` | **Obsidian** (knowledge hub) |
| `SUPER + P` | **Pomodoro Menu** (interactive Rofi task selector from Obsidian Vault) |
| `SUPER + Shift + P` | **Pomodoro Toggle** (instant start/pause focus countdown) |
| `SUPER + Shift + Space` / `SUPER + H` | **Handy Offline Speech-to-Text** (toggle recording → transcribe locally & paste) |
| `SUPER + Shift + H` | **Handy Settings & History** (floating centered window) |
| `SUPER + Ctrl + Space` | **Handy Cancel** (abort active recording without pasting) |
| `SUPER + K` | **Keyboard Layout Toggle** (instant switch between US-Intl and BR-ABNT2 with Mako OSD) |
| `SUPER + Shift + K` | **Keyboard Layout Menu** (interactive Rofi layout picker) |
| `Alt + Shift` | **Hardware Keyboard Layout Switch** (via XKB toggle) |
| `SUPER + J` | **Spotify** (floating centered, native Wayland, Gruvbox Amberglow theme) |
| `SUPER + Space` | **Toggle Floating Window** |
| `SUPER + F` | **Toggle Fullscreen** |
| `SUPER + Tab` | **Toggle Overview** |
| `Print` / `SUPER + Print` | **Screenshots** (saved directly to `~/Pictures/Screenshots`) |
| `XF86AudioRaiseVolume` | **Volume +5%** (sound tick feedback + retro Mako OSD) |
| `XF86AudioLowerVolume` | **Volume -5%** (sound tick feedback + retro Mako OSD) |
| `XF86AudioMute` | **Toggle Audio Mute** (with OSD status) |
| `XF86AudioMicMute` | **Toggle Microphone Mute** (with OSD status) |

---

## 🔊 Audio, HyperX Cloud III S Wireless DSP & OSD Feedback

Volume keys trigger [`~/.config/mango/scripts/volume.sh`](.config/mango/scripts/volume.sh):
1. Adjusts volume using `wpctl`.
2. Emits immediate audio feedback tick using `canberra-gtk-play` or `pw-play` (`audio-volume-change.oga`).
3. Sends a synchronous Mako notification (`-h string:synchronous:volume -h int:value:<pct>`) that updates smoothly in-place without flooding the notification queue.

### 🎧 HyperX Cloud III S Wireless — B&K 5128 Lab-Calibrated PipeWire + EasyEffects 8 Tuning
Controlled via [`~/.local/bin/hyperx-audio`](.local/bin/hyperx-audio), a live **Waybar CRT pill** (`󰋋 HI-FI` / `󰖔 NIGHT` / `󰿎 CINE` / `󰋎 CALL` / `󰓃 FLAT`), and an **Amberglow Rofi menu** (`SUPER + Shift + E`):
- **PipeWire Hi-Fi & Transport:** `resample.quality = 10`, native `44.1/48/88.2/96 kHz` clock switching, `session.suspend-timeout-seconds = 0` (zero wake pops on 2.4 GHz USB dongle & BT), and automatic Bluetooth **`SBC-XQ` (~551 kbps)** preference over Linux `fdk-aac` (which rolls off at 17 kHz).
- **`HyperX-Music-HiFi` (Default):** 11-band B&K 5128 calibrated parametric EQ (`JM-1/IEF 2025` + `+3.0 dB @ 85 Hz` safe sub-bass, `+3.2 dB @ 275 Hz` structural dip fix, `+3.0 dB @ 4 kHz` pinna fix, `-1.8/-1.4/-2.6 dB` glare/sibilance control, `-4.5 dB` preamp) + official **BS2B Jan Meier (`650 Hz / 9.5 dB`)** crossfeed + **True-Peak/24-bit** brickwall limiter (`-0.8 dB`).
- **`HyperX-Music-Night`:** Low-volume listening mode adding **LSP Loudness Compensator (`ISO 226-2023`, `-14 dB`, `Compensate: ON`)** for full sub-bass & sparkle at quiet late-night volume.
- **`HyperX-Video-Cinema`:** Dialogue-first B&K 5128 EQ + **Calf Split De-esser (`4800 Hz`)** + transparent **LSP Wideband Compressor with `110 Hz` Sidechain HPF** (zero bass pumping on explosions!) + EBU R128 AutoGain (`-16 LUFS`, `15 s` history) + True-Peak limiter.
- **`HyperX-Call-Voice`:** `85 Hz–10.5 kHz` vocal bandpass + consonant boost + Split De-esser + EBU R128 AutoGain (`-18 LUFS`) + True-Peak limiter.
- **`HyperX-Studio-Flat`:** Strict B&K 5128 → **JM-1 / IEF 2025** pure neutral reference (zero spatial coloring).
- **`HyperX-Mic-Studio` (Input):** **DeepFilterNet (`48 kHz` neural denoiser)** → 10 mm Boom Mic EQ (`HP 85 Hz`, `+2.5 dB @ 160 Hz`, `-2 dB @ 400 Hz`, `+2.2 dB @ 3 kHz`) → **LSP Downward Expander** → Wideband De-esser → Broadcast Compressor (`100 Hz SC-HPF`, `+7 dB` makeup) → True-Peak limiter.
- **Waybar Pill Controls:** Left-click = Rofi Tuning Menu · Right-click = Cycle Preset · Middle-click = Toggle Bypass (instant A/B).

---

## ⌨️ Cedilla (`ç`) on Wayland / US-Intl

For users with US-International keyboard layouts (`' + c = ç`):
- **Daemon:** Fcitx5 autostarted via [`.config/mango/autostart.sh`](.config/mango/autostart.sh).
- **Environment:** `INPUT_METHOD`, `GTK_IM_MODULE`, `QT_IM_MODULE`, `XMODIFIERS`, and `XCOMPOSEFILE` exported to DBus and systemd in [`.config/mango/env.conf`](.config/mango/env.conf).
- **Compose Table:** Custom [`.XCompose`](.XCompose) file mapping `<dead_acute> + c` to `ç`.
- **Browser Flags:** Automated Wayland IME integration for Brave, Chrome, Chromium, and Electron:
  ```text
  --ozone-platform=wayland
  --enable-wayland-ime
  --wayland-text-input-version=3
  ```

---

## 🍅 Pomodoro & Focus Hub (Waybar + Obsidian Sync)

- **Status Bar Integration:** Embedded left module beside Pac-Man update indicator, styled with glowing CRT phosphor amber (`#e8952d` / `#f2a94a`) and phosphor charging green (`#9dbb5c`) for breaks.
- **Multi-Monitor Lockstep:** Unix Domain Socket Master/Subscriber daemon synchronizing timers across multiple displays (`eDP-1`, `HDMI-A-1`) with zero drift and single-source event logging.
- **Automated Obsidian Logging:** Automatically records completed and interrupted focus sessions into `🍅 Pomodoro & Focus Log.md` in your Obsidian Vault with Dataview inline fields (`(pomodoro:: WORK)`) and daily markdown tables.
- **Vault Task Integration (`SUPER+P`):** Reads pending tasks (`- [ ]`) directly from `🎯 Central de Tarefas & Missão.md` via Rofi, allowing you to pick your active focus topic on the fly.
- **Mouse Controls on Waybar:** Left click to toggle start/pause, Right click to reset, Middle click for Rofi menu, Scroll up/down to skip/reset.

---

## 🎵 Clock Audio Visualizer & Floating CAVA (Waybar + PipeWire)

- **Center Placement:** Embedded in `modules-center` alongside the clock, styled in matching phosphor amber with zero-radius geometry.
- **Live Spectrum Analysis:** Pure monospace Unicode block glyphs (` ▂▄▆▇▅▃ `) reacting to rhythm, bass, and frequencies across all active PipeWire/MPRIS media players.
- **Zero Idle Overhead:** Automatically stops background audio capture and collapses into hidden state (`hide-empty-text: true`) when music is paused or stopped.
- **Interactive Controls & Floating CAVA:**
  - **Left Click:** Toggles a dedicated, floating, centered CAVA terminal window (`kitty --class cava-float`) with a 60fps 6-stop Amberglow phosphor CRT gradient.
  - **Right Click:** Play / Pause.
  - **Middle Click:** Next track.
  - **Scroll Up / Down:** Adjust volume (+- 5%).

---

## 📥 Collapsible System Tray Drawer (Windows-style Chevron)

- **Minimalist Default:** Replaces permanently visible cluttered tray icons with a discrete phosphor chevron (`󰅃`).
- **Click-to-Reveal:** Native Waybar group drawer that expands smoothly to reveal active background system tray icons on click, collapsing back on second click.
- **Seamless Amberglow Integration:** Matches the CRT scanline aesthetic with phosphor amber borders and hover highlights.
- **Universal Amberglow System Tray Icons & Menus:** Every app in the system tray (ZapZap, Vesktop, Telegram, Handy, Fcitx5, or any future app) is automatically remapped onto the Amberglow phosphor ramp (`#2c2115 → #e8952d → #f5d79b`) via [`.config/waybar/mango/tray-amberglow.c`](.config/waybar/mango/tray-amberglow.c) + `#tray menu` / `tooltip` CRT styling in [`.config/waybar/mango/style.css`](.config/waybar/mango/style.css).

---

## 🎛️ Rofi Session & Mode Keyboard Navigation (`SUPER+D`)

- **Cycle Sessions / Modes:** Press `Tab` or `Shift+Right` / `Control+Tab` / `Alt+Right` / `Alt+l` to cycle forward across all 10 modal sessions (`apps`, `run`, `win`, `calc`, `wifi`, `bt`, `keys`, `layout`, `audio`, `notif`).
- **Reverse Cycle:** Press `Shift+Tab` (`ISO_Left_Tab`) or `Shift+Left` / `Control+Shift+Tab` / `Alt+Left` / `Alt+h` to cycle backwards.
- **Entry Navigation:** Standard keyboard navigation (`Up` / `Down`, `Ctrl+P` / `Ctrl+N`) with zero conflicting keybinding warnings.

---

## 🎧 Spotify + Spicetify (Gruvbox Amberglow — Rootless Native Wayland)

- **Keybinding:** `SUPER + J` opens **Spotify Desktop** centered & floating (`72% × 80%`) via [`~/.local/bin/spotify`](.local/bin/spotify) with native Wayland + Fcitx5 IME flags (`--ozone-platform=wayland --enable-wayland-ime`).
- **Matched Gruvbox Amberglow Palette:** Custom `[Amberglow]` color scheme in [`.config/spicetify/Themes/Gruvify/color.ini`](.config/spicetify/Themes/Gruvify/color.ini) and Spotify 1.2+/1.3+ CSS variable overrides in [`.config/spicetify/Themes/Gruvify/user.css`](.config/spicetify/Themes/Gruvify/user.css) (`#1a150f` base, `#241d15` surfaces, `#4a3f30` 1px borders, `#e0d4b0` text, `#e8952d`/`#ffaa40` phosphor amber accents, `3px` crisp corners).
- **One-Command Fresh Install / Update (No `sudo` Required):**
  ```sh
  # 1. Deploy the dotfiles (MangoWM binds/rules, Spicetify theme, wrapper & .desktop)
  ./install.sh -m mango -m spotify -m bin -m desktop --link --yes

  # 2. Download official native Spotify (.deb) + bundle libayatana-indicator/ayatana-ido + install Spicetify & apply theme
  ~/.local/bin/install-spotify-amberglow
  ```
- **Switch Color Scheme Anytime:**
  ```sh
  # Amberglow (default — matches MangoWM/Waybar/Mako/Brave)
  spicetify config color_scheme Amberglow && spicetify apply

  # Classic Gruvbox Dark (#282828)
  spicetify config color_scheme Gruvbox && spicetify apply
  ```

---

## 🖥️ Wayland Screen Sharing (Vesktop + Hybrid Intel/NVIDIA)

- **Portal Config ([`.config/xdg-desktop-portal-wlr/config`](.config/xdg-desktop-portal-wlr/config)):** Forces `force_mod_linear=1` (`output_name=HDMI-A-1`, `max_fps=60`, `chooser_type=none`) to prevent DMA-BUF modifier mismatch (infinite loading spinner) on hybrid Intel/NVIDIA laptops running wlroots/MangoWM.
- **Vesktop Flags ([`.config/vesktop-flags.conf`](.config/vesktop-flags.conf)):** Enables `--enable-features=WebRTCPipeWireCapturer` with `--disable-accelerated-video-decode` + `--disable-features=VaapiVideoDecoder` for reliable PipeWire screen sharing and viewing.
- **Setup on a Fresh Machine:**
  ```sh
  sudo pacman -S --needed xdg-desktop-portal xdg-desktop-portal-wlr xdg-desktop-portal-gtk
  ./install.sh -m env -m bin -m desktop --link --yes
  systemctl --user restart xdg-desktop-portal xdg-desktop-portal-wlr
  ```

---

## 🎙️ Offline Speech-to-Text (Handy + Whisper Turbo GPU)

- **100% Local & Private:** Powered by [`cjpais/Handy`](https://github.com/cjpais/Handy) (`handy-bin` on AUR) with Vulkan GPU acceleration, automatic language detection (`PT` / `EN` / `ES`), and native Wayland pasting via `wl-copy` + `wtype` (with `ydotool` user service as fallback).
- **Keybindings (via [`~/.local/bin/handy-toggle`](.local/bin/handy-toggle)):**
  - `SUPER + Shift + Space` or `SUPER + H` — Toggle dictation on/off (starts hidden automatically if closed).
  - `SUPER + Shift + H` — Open Handy floating window (transcription history, model manager, microphone selection).
  - `SUPER + Ctrl + Space` — Cancel active recording immediately.
- **Autostart:** Launched silently in the background (`handy-toggle daemon`) from [`.config/mango/autostart.sh`](.config/mango/autostart.sh).
- **Amberglow CRT Theme (Overlay + Settings Window):** Rootless WebKitGTK CSS injector ([`.config/handy/webkit-css-injector.c`](.config/handy/webkit-css-injector.c) + [`.config/handy/amberglow.css`](.config/handy/amberglow.css)) automatically compiled by `./install.sh -m handy`, replacing Handy's pink/grey palette with Amberglow obsidian (`#16120c`), crisp zero-radius `2px` amber borders (`#e8952d`), CRT scanlines, and glowing phosphor voice bars (`#ffaa40`). Survives `yay -Syu` updates.
- **Recommended Model:** `Whisper Large v3 Turbo (Q8_0)` (~845 MB, multilingual, Vulkan GPU accelerated).

---

## 📦 Required Apps & Dependencies

All required packages are tracked cleanly in [`packages/pacman.txt`](packages/pacman.txt) (official Arch / CachyOS repos) and [`packages/aur.txt`](packages/aur.txt) (AUR):

- **Core Desktop:** `mangowm` (or `mangowc-git` on vanilla Arch), `waybar`, `rofi`, `mako`, `swaybg`, `swaylock`, `swayidle`, `ly`, `wlr-randr`, `polkit-gnome`, `xdg-desktop-portal`, `xdg-desktop-portal-gtk`, `xdg-desktop-portal-wlr`
- **Wayland Input, Clipboard & Speech-to-Text:** `handy-bin` (AUR), `wtype`, `ydotool`, `xdotool`, `wl-clipboard`, `cliphist`, `grim`, `slurp`, `satty`, `fcitx5`, `fcitx5-gtk`, `fcitx5-qt`, `fcitx5-configtool`
- **Audio & Media:** `pipewire`, `pipewire-pulse`, `pipewire-alsa`, `wireplumber`, `pavucontrol`, `playerctl`, `libnotify`, `libcanberra`, `cava`, `mpv`, `ffmpeg`
- **Terminals, Utilities & Apps:** `kitty`, `alacritty`, `yazi`, `nautilus`, `neovim`, `jq`, `libqalculate`, `python`, `brightnessctl`, `imagemagick`, `networkmanager`, `bluez`, `bluez-utils`, `mangohud`, `obsidian`, `brave-origin-nightly-bin` (AUR), `vesktop` (AUR)
- **Fonts & Cursors:** `otf-departure-mono-nerd` (AUR), `bibata-cursor-theme-bin` (AUR), `noto-fonts`, `noto-fonts-emoji`, `papirus-icon-theme`

Install everything in one command on a fresh system:
```sh
./install.sh --install-deps
./install.sh --link --yes
```

---

## 🚀 Installation & Maintenance

The repository includes a comprehensive modular installer and manager script (`install.sh`):

### Automated Installation
```sh
# 1. Clone the repository
git clone https://github.com/chevalierjvps/dotfiles.git ~/amberglow-dotfiles
cd ~/amberglow-dotfiles

# 2. Run the interactive installer
./install.sh

# Or run non-interactive symlink setup (recommended for live editing):
./install.sh --link --yes
```

### Modular Component Deployment
Install only the components you need:
```sh
./install.sh -m waybar -m rofi     # Deploy only Waybar and Rofi
./install.sh -m mango -m bin       # Deploy only MangoWM and custom utilities
./install.sh --check              # Check required system dependencies
```

### Continuous Updates & Maintenance
Pull the latest changes, update symlinks, verify execution permissions, and live-reload running components without logging out:
```sh
./install.sh --update
```

---

<div align="center">

Crafted with care by **chevalierjvps**

</div>
