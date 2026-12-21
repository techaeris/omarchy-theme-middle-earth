<div align="center">

<img src="assets/icon.png" alt="Middle Earth Omarchy Theme Emblem" width="180" />

# Middle Earth for Omarchy

**A dark, atmospheric Lord of the Rings–inspired theme for Omarchy 4.6+, Arch Linux & Hyprland**

[![Omarchy 4.6+](https://img.shields.io/badge/Omarchy-4.6%2B-c8a261?style=for-the-badge&labelColor=151b1a)](https://omarchy.org/)
[![Arch Linux](https://img.shields.io/badge/Arch%20Linux-blue?style=for-the-badge&logo=archlinux&logoColor=c8a261&color=3b564e&labelColor=151b1a)](https://archlinux.org/)
[![Hyprland](https://img.shields.io/badge/Hyprland-Wayland-6fa39a?style=for-the-badge&labelColor=151b1a)](https://hyprland.org/)
[![Strata](https://img.shields.io/badge/Strata%20%26%20Flea-Quattro%20Sync-c8a261?style=for-the-badge&labelColor=151b1a)](#what-is-themed)
[![License: MIT](https://img.shields.io/badge/Config%20License-MIT-7fa074?style=for-the-badge&labelColor=151b1a)](LICENSE)

<br />

<img src="assets/hero-showcase-v2.webp" alt="Middle Earth Omarchy Theme Showcase" width="100%" />

</div>

https://github.com/user-attachments/assets/47d5db92-e9b3-4d0b-b2ed-203065d65c28

---

## Overview

**Middle Earth** brings the misty stone, ancient forests, and antique gold filigree of Tolkien's world to **Omarchy 4.6+**. Every color in [`colors.toml`](colors.toml) was curated directly from **Dogan Ural's** atmospheric Middle-earth landscape paintings—anchoring the desktop in deep forest-slate (`#151b1a`), dark stone surfaces (`#242d29`), Rivendell mist text (`#d3e1db`), Golden Lorien highlights (`#c8a261`), Deep River Teal selections (`#3b564e`), and Mordor ember alerts (`#d45122`), all validated to WCAG AA/AAA readability standards via `omarchy agent look theme`.

### What Is Themed

- **Hyprland (`hyprland.lua` & `colors.toml`):** Antique Lorien gold → Elven silver → Deep River Teal `45deg` active border gradient, dark stone inactive borders, subtle stone/glass blur, and deep drop shadows.
- **Omarchy 4.6 Shell (`shell.toml`):** Skins the top bar, app launcher, Omarchy menu, notifications, OSD, polkit dialogs, carousel background switcher, and lockscreen with dark forest-slate surfaces, Elven silver borders, and Lorien gold focus rings.
- **Terminals (Auto-generated from `colors.toml`):** Full 16-color + selection/cursor palettes for **Ghostty**, **Alacritty**, **Foot**, and **Kitty**.
- **GTK 3 & GTK 4 (`gtk.css` + optional sync hook):** Cohesive dark forest-slate window backgrounds, raised stone cards, river-teal selections, and gold accents across GTK apps and dialogs.
- **File Managers (Strata & Flea):** Full live **Omarchy Quattro** theme sync out of the box for both **Strata** and **Flea**, plus a standalone [`strata.toml`](strata.toml) custom palette for Strata's theme library.
- **Optional Lockscreen Explorer Designs ([`lock-designs/MiddleEarth.qml`](lock-designs/MiddleEarth.qml) & [`lock-designs/MiddleEarthEditorial.qml`](lock-designs/MiddleEarthEditorial.qml)):** Two custom QML lockscreen variants—a **Centered Gilded HUD** and an **Asymmetric Bottom-Left Editorial** layout—both featuring a gilded Lorien Gold pill password box, classical serif 12h/24h clock & date, location-based `°F`/`°C` weather, and dynamic `$USER` indicator.
- **Optional Extras ([`cursors/Middle-Earth-Gold/`](cursors/Middle-Earth-Gold/) & [`fastfetch/`](fastfetch/)):** Dual XCursor + vector Hyprcursor **Middle-Earth-Gold** cursor theme and a custom **White Tree of Gondor** Fastfetch ASCII layout.
- **System & Developer Ecosystem:** Automatically skins **Chromium/Helium** browser chrome, **Qt**, **btop**, **Neovim**, **Helix**, **VS Code**, **Obsidian**, **fcitx5**, and RGB keyboard backlighting via Omarchy's native template engine.

---

<div align="center">
  <img src="assets/banner-divider.png" alt="Middle Earth Blended Vista Divider" width="100%" />
</div>

---

## Desktop Screenshots

<div align="center">
  <img src="assets/desktop-showcase.png" alt="Floating Terminal Showcase (Neovim, Fastfetch & Btop)" width="100%" />
  <br />
  <em>Floating Terminal Showcase (Neovim, Fastfetch &amp; Btop)</em>
</div>

<br />

| Omarchy Menu & Asymmetric Wallpaper | App Launcher & Gold-Tinted Icons |
| :---: | :---: |
| ![Omarchy Menu](assets/screenshots/screenshot-01.png) | ![App Launcher](assets/screenshots/screenshot-02.png) |

| Background Switcher (60 Wallpapers) | Strata File Manager & Ghostty Terminal |
| :---: | :---: |
| ![Background Switcher](assets/screenshots/screenshot-03.png) | ![Strata and Ghostty](assets/screenshots/screenshot-04.png) |

<div align="center">
  <img src="assets/screenshots/screenshot-05.png" alt="Ghostty Fastfetch with Middle Earth Palette" width="88%" />
  <br />
  <em>Ghostty + fastfetch showcasing the active Middle Earth Omarchy 4.6 palette</em>
</div>

<br />

| Optional Lockscreen — Centered Gilded HUD (`MiddleEarth.qml`) | Optional Lockscreen — Asymmetric Editorial (`MiddleEarthEditorial.qml`) |
| :---: | :---: |
| ![Optional Middle Earth Lockscreen — Centered Gilded HUD](assets/lockscreen-preview-1.webp) | ![Optional Middle Earth Editorial Lockscreen — Legolas](assets/lockscreen-editorial-preview.webp) |

<div align="center">
  <em>Two optional <a href="#optional-lockscreen-lockscreen-explorer">Lockscreen Explorer variants</a>: Centered Gilded HUD over the 5-panel panorama &amp; Asymmetric Bottom-Left Editorial over Dogan Ural's Legolas portrait</em>
</div>

### Wallpaper Flavors

| Gandalf — Fellowship Edition | Aragorn — Fellowship Edition |
| :---: | :---: |
| ![Gandalf — Fellowship Edition](backgrounds/gandalf.jpg) | ![Aragorn — Fellowship Edition](backgrounds/aragorn.jpg) |

| The Balrog — Shadow & Flame | Rivendell — Scenic Landscape Panel |
| :---: | :---: |
| ![The Balrog — Shadow & Flame](backgrounds/balrog.jpg) | ![Rivendell — Scenic Landscape Panel](backgrounds/middle_earth_single_09.jpg) |

| Sauron — Double-Exposure Art by Dogan Ural (Left) | Galadriel — Double-Exposure Art by Dogan Ural (Right) |
| :---: | :---: |
| ![Sauron — Double-Exposure Art by Dogan Ural](assets/preview-sauron-dogan.webp) | ![Galadriel — Double-Exposure Art by Dogan Ural](assets/preview-galadriel-dogan.webp) |

<div align="center">
  <img src="assets/preview-gondor-dogan.webp" alt="Gondor — Widescreen Scenic Landscape by Dogan Ural" width="88%" />
  <br />
  <em>Gondor (Minas Tirith) — Widescreen Framed Gallery Edition by Dogan Ural with bottom-right Middle Earth branding</em>
</div>

---

## Color Palette

| Role | Name | Hex | Swatch |
| :--- | :--- | :---: | :---: |
| **Background** | Deep Forest Slate | `#151b1a` | ![#151b1a](https://img.shields.io/badge/%20-151b1a?style=flat-square&color=151b1a) |
| **Dark Surface** | Ancient Forest Shadow | `#1a221f` | ![#1a221f](https://img.shields.io/badge/%20-1a221f?style=flat-square&color=1a221f) |
| **Surface / Cards** | Dark Stone | `#242d29` | ![#242d29](https://img.shields.io/badge/%20-242d29?style=flat-square&color=242d29) |
| **Active / Selection** | Deep River Teal | `#3b564e` | ![#3b564e](https://img.shields.io/badge/%20-3b564e?style=flat-square&color=3b564e) |
| **Muted / Comments** | Weathered Stone | `#616d67` | ![#616d67](https://img.shields.io/badge/%20-616d67?style=flat-square&color=616d67) |
| **Border / Secondary Text** | Elven Silver | `#c2cfca` | ![#c2cfca](https://img.shields.io/badge/%20-c2cfca?style=flat-square&color=c2cfca) |
| **Primary Foreground** | Rivendell Mist | `#d3e1db` | ![#d3e1db](https://img.shields.io/badge/%20-d3e1db?style=flat-square&color=d3e1db) |
| **Accent / Highlights** | Golden Lorien / Argonath Gold | `#c8a261` | ![#c8a261](https://img.shields.io/badge/%20-c8a261?style=flat-square&color=c8a261) |
| **Warning / Alert** | Mordor Embers | `#d45122` | ![#d45122](https://img.shields.io/badge/%20-d45122?style=flat-square&color=d45122) |
| **Green** | Fangorn Moss | `#7fa074` | ![#7fa074](https://img.shields.io/badge/%20-7fa074?style=flat-square&color=7fa074) |
| **Cyan** | Anduin River Mist | `#6fa39a` | ![#6fa39a](https://img.shields.io/badge/%20-6fa39a?style=flat-square&color=6fa39a) |
| **Blue** | Caradhras Alpine Slate | `#6e929e` | ![#6e929e](https://img.shields.io/badge/%20-6e929e?style=flat-square&color=6e929e) |
| **Magenta** | Doors of Durin Twilight | `#a9879e` | ![#a9879e](https://img.shields.io/badge/%20-a9879e?style=flat-square&color=a9879e) |
| **Orange** | Hearth of Bree | `#d67d3e` | ![#d67d3e](https://img.shields.io/badge/%20-d67d3e?style=flat-square&color=d67d3e) |

---

## Wallpaper Collection (`60 × 2880×1800` 16:10 Wallpapers)

Every wallpaper in [`backgrounds/`](backgrounds/) is mastered at crisp `2880×1800` (16:10) with **zero cropping** so every vertical detail, scene title, and original artist credit remains 100% intact on both 16:10 laptops and 16:9 external monitors.

### 4 Five-Panel Panoramic Montages (All 20 Scenes)
Each panorama arranges five portrait paintings side-by-side separated by thin carved stone and antique gold filigree dividers placed strictly outside the panel bounds:

1. `middle_earth_pan_1.jpg` — **Argonath · Bree · Caradhras · Doors of Durin · Edoras**
2. `middle_earth_pan_2.jpg` — **Esgaroth · Fangorn · Grey Havens · Helm's Deep · Isengard**
3. `middle_earth_pan_3.jpg` — **Khazad-Dûm · Lothlórien · Minas Morgul · Minas Tirith · Mordor**
4. `middle_earth_pan_4.jpg` — **Moria · Mount Doom · Pelennor Fields · Rivendell · The Shire**

### 19 Alternating Asymmetric Single-Scene Wallpapers
Ten **Image-Right / Typography-Left** (odd) and nine **Image-Left / Typography-Right** (even) compositions featuring full-height uncropped portraits in antique gold Elven corner frames over textured ancient slate stone with chiseled gold serif lettering and Elven knotwork:

| File | Scene | Layout |
| :--- | :--- | :--- |
| `middle_earth_single_01.jpg` | **Doors of Durin** | Image Right · Typography Left |
| `middle_earth_single_02.jpg` | **Argonath** | Image Left · Typography Right |
| `middle_earth_single_03.jpg` | **Fangorn** | Image Right · Typography Left |
| `middle_earth_single_04.jpg` | **Helm's Deep** | Image Left · Typography Right |
| `middle_earth_single_05.jpg` | **Khazad-Dûm** | Image Right · Typography Left |
| `middle_earth_single_06.jpg` | **Minas Morgul** | Image Left · Typography Right |
| `middle_earth_single_07.jpg` | **Minas Tirith** | Image Right · Typography Left |
| `middle_earth_single_08.jpg` | **Mordor** | Image Left · Typography Right |
| `middle_earth_single_09.jpg` | **Rivendell** | Image Right · Typography Left |
| `middle_earth_single_10.jpg` | **The Shire** | Image Left · Typography Right |
| `middle_earth_single_11.jpg` | **Bree** | Image Right · Typography Left |
| `middle_earth_single_12.jpg` | **Caradhras** | Image Left · Typography Right |
| `middle_earth_single_13.jpg` | **Esgaroth** | Image Right · Typography Left |
| `middle_earth_single_14.jpg` | **Grey Havens** | Image Left · Typography Right |
| `middle_earth_single_15.jpg` | **Isengard** | Image Right · Typography Left |
| `middle_earth_single_16.jpg` | **Lothlórien** | Image Left · Typography Right |
| `middle_earth_single_17.jpg` | **Moria** | Image Right · Typography Left |
| `middle_earth_single_18.jpg` | **Mount Doom** | Image Left · Typography Right |
| `middle_earth_single_19.jpg` | **Pelennor Fields** | Image Right · Typography Left |

### 1 Widescreen Scenic Landscape Wallpaper (`2880×1800` · `400 PPI`)
A full-width widescreen gallery card framing **Dogan Ural's** panoramic **Gondor (Minas Tirith)** landscape (`2640×1480` uncropped in a crisp `2px` Lorien Gold frame) over textured deep forest-slate stone (`#151b1a`) inside an ornate Lorien Gold double-hairline corner-flourish border, with Middle Earth theme branding in the bottom-right gallery margin so 100% of the artwork and artist watermark stay unobstructed:

- `gondor-dogan.jpg` — **Gondor (Minas Tirith)** *(Widescreen Framed Gallery Edition · Bottom-Right Middle Earth Branding)*

### 20 Dogan Ural Double-Exposure Character Wallpapers (`2880×1800` · `400 PPI`)
Alternating **Artwork-Right / Typography-Left** and **Artwork-Left / Typography-Right** framed gallery cards showcasing **Dogan Ural's** 3:4 double-exposure Middle-earth character artworks (`1140×1520` uncropped in a crisp `2px` Lorien Gold frame) set over textured deep forest-slate stone (`#151b1a`) inside an ornate Lorien Gold corner-flourish border:

| File | Character / Subject | Layout |
| :--- | :--- | :--- |
| `aragorn-dogan.png` | **Aragorn** | Artwork Right · Typography Left |
| `arwen-dogan.png` | **Arwen** | Artwork Left · Typography Right |
| `bilbo-dogan.png` | **Bilbo** | Artwork Right · Typography Left |
| `boromir-dogan.png` | **Boromir** | Artwork Left · Typography Right |
| `elrond-dogan.png` | **Elrond** | Artwork Right · Typography Left |
| `eowyn-dogan.png` | **Éowyn** | Artwork Left · Typography Right |
| `faramir-dogan.png` | **Faramir** | Artwork Right · Typography Left |
| `frodo-dogan.png` | **Frodo** | Artwork Left · Typography Right |
| `galadriel-dogan.png` | **Galadriel** | Artwork Right · Typography Left |
| `gandalf-dogan.png` | **Gandalf** | Artwork Left · Typography Right |
| `gimli-dogan.png` | **Gimli** | Artwork Right · Typography Left |
| `gollum-dogan.png` | **Gollum** | Artwork Left · Typography Right |
| `legolas-dogan.png` | **Legolas** | Artwork Right · Typography Left |
| `samwise-dogan.png` | **Samwise** | Artwork Left · Typography Right |
| `saruman-dogan.png` | **Saruman** | Artwork Right · Typography Left |
| `sauron-dogan.png` | **Sauron** | Artwork Left · Typography Right |
| `theoden-dogan.png` | **Théoden** | Artwork Right · Typography Left |
| `thranduil-dogan.png` | **Thranduil** | Artwork Left · Typography Right |
| `tolkien-dogan.png` | **J.R.R. Tolkien** | Artwork Right · Typography Left |
| `witch-king-dogan.png` | **The Witch-king** | Artwork Left · Typography Right |

### 2 Custom Middle Earth Omarchy Theme Emblem Wallpapers
- `middle-earth-omarchy-theme-built-by-techaeris.jpg` — **Middle Earth · Omarchy Community Theme Emblem** (centered Doors-of-Durin Arch & White Tree crest framed in antique Lorien gold on deep forest-slate stone)
- `techaeris.png` — **Techaeris · Middle Earth Omarchy Community Theme Emblem** (centered emerald phoenix crest inside the Doors-of-Durin Arch & golden White Tree on deep forest-slate stone, `2880×1800` · `400 PPI`)

### 14 Custom Middle-earth Character Portrait Wallpapers (`2880×1800` · `400 PPI`)
Custom character designs created for this theme—featuring the Fellowship of the Ring, rulers, and creatures/foes—framed in antique gold Elven corner borders over deep forest-slate stone with chiseled `MIDDLE EARTH` typography and lore titles:

| File | Character | Layout |
| :--- | :--- | :--- |
| `aragorn.jpg` | **Aragorn** | Portrait Left · Typography Right |
| `balrog.jpg` | **The Balrog** | Portrait Left · Typography Right |
| `boromir.jpg` | **Boromir** | Portrait Left · Typography Right |
| `frodo-baggins.jpg` | **Frodo Baggins** | Portrait Left · Typography Right |
| `galadriel.jpg` | **Galadriel** | Portrait Left · Typography Right |
| `gandalf.jpg` | **Gandalf** | Portrait Right · Typography Left |
| `gimli.jpg` | **Gimli** | Portrait Right · Typography Left |
| `gollum.jpg` | **Gollum** | Portrait Right · Typography Left |
| `legolas.jpg` | **Legolas** | Portrait Right · Typography Left |
| `meriadoc-brandybuck.jpg` | **Meriadoc Brandybuck** | Portrait Left · Typography Right |
| `peregrin-took.jpg` | **Peregrin Took** | Portrait Right · Typography Left |
| `samwise-gamgee.jpg` | **Samwise Gamgee** | Portrait Right · Typography Left |
| `sauron.jpg` | **Sauron** | Portrait Right · Typography Left |
| `witch-king.jpg` | **The Witch-king** | Portrait Left · Typography Right |

---

## Multi-Monitor & Aspect-Ratio Support

All 60 source wallpapers are mastered at `2880×1800` (16:10) so 16:10 displays render them natively with zero modification. When paired with external or ultrawide displays of a different aspect ratio (**16:9**, **21:9**, **32:9**, or rotated portrait monitors), [`scripts/adapt-wallpapers.sh`](scripts/adapt-wallpapers.sh) automatically preserves 100% of the artwork, scene titles, and Dogan Ural's original artist attribution without cropping or stretching:

- **Dynamic Monitor Detection:** Queries every active output via `hyprctl monitors -j` (accounting for resolution and rotation `transform`)—no hardcoded display names required.
- **Native Displays Untouched:** Any monitor matching the source wallpaper's aspect ratio keeps the original file directly.
- **Seamless Borderless Edge Blending:** For mismatched monitors, generates and caches exact target-resolution canvases in `~/.cache/omarchy-bg-adapted/` by smoothly extending the source wallpaper's outer edges to fill the display with zero visible seams, borders, or divider lines.
- **Broad Daemon Support & Hotplug Mode:** Automatically integrates with Omarchy 4.6+ (`omarchy-shell`), `swww`, `hyprpaper`, and `swaybg`, is wired into Omarchy theme/wallpaper hooks (`hooks/theme-set` and `hooks/bg-next`) by `./install.sh`, and supports live monitor hotplug events via:

```bash
# Adapt once for currently connected displays
omarchy-adapt-wallpapers

# Watch Hyprland IPC (.socket2.sock) for monitor hotplug events
omarchy-adapt-wallpapers --watch
```

*(Requires `hyprctl`, `jq`, and ImageMagick `magick`; optional `socat` or `python3` for `--watch`.)*

---

## Optional Lockscreen (Lockscreen Explorer)

Two optional custom lockscreen variants for Omarchy's **Lockscreen Explorer** plugin (`io.github.sirjul1337.lock-explorer`) are bundled in [`lock-designs/`](lock-designs/) so you can choose between a **Centered Gilded HUD** and an **Asymmetric Bottom-Left Editorial** layout:

| Variant | File | Lockscreen Explorer ID | Best Paired With |
| :--- | :--- | :--- | :--- |
| **Middle Earth** *(Centered Gilded HUD)* | [`lock-designs/MiddleEarth.qml`](lock-designs/MiddleEarth.qml) | `my-middleearth` | Panoramic montages & centered emblem wallpapers |
| **Middle Earth Editorial** *(Asymmetric Bottom-Left)* | [`lock-designs/MiddleEarthEditorial.qml`](lock-designs/MiddleEarthEditorial.qml) | `my-middleeartheditorial` | Right-aligned character portraits & asymmetric scenic panels |

### Middle Earth Editorial (Asymmetric Bottom-Left)

<div align="center">
  <img src="assets/lockscreen-editorial-preview.webp" alt="Middle Earth Editorial Lockscreen Explorer Preview — Legolas" width="100%" />
  <br />
  <em>Middle Earth Editorial (asymmetric bottom-left layout) over Dogan Ural's Legolas double-exposure portrait</em>
</div>

### Middle Earth (Centered Gilded HUD)

<div align="center">
  <img src="assets/lockscreen-preview-1.webp" alt="Middle Earth Lockscreen Explorer Preview — Panoramic Montage" width="100%" />
  <br />
  <em>Middle Earth Centered Gilded HUD over the 5-panel Middle-earth panoramic wallpaper</em>
</div>

<br />

| Saruman Double-Exposure Lockscreen | Argonath Single-Scene Lockscreen |
| :---: | :---: |
| ![Middle Earth Lockscreen — Saruman](assets/lockscreen-preview-2.webp) | ![Middle Earth Lockscreen — Argonath](assets/lockscreen-preview-3.webp) |

### Features

- **Crisp Active Wallpaper Framing:** Displays your current Omarchy wallpaper with subtle blur and gentle dimming so Dogan Ural's character portraits, landscapes, deep forest-slate stone (`#151b1a`), and antique gold frames stay vivid and legible.
- **Classical Serif Clock, Date & Weather:** Uses `Garamond` (with automatic fallback to `EB Garamond`, `Cormorant Garamond`, `Cinzel`, `Noto Serif Display`, or `Liberation Serif`) wired directly to Lockscreen Explorer's **12-hour / 24-hour** setting, paired with single-line IP-auto-located `wttr.in` weather (`°F`/`°C`, cached 30 minutes with bounded timeouts so offline boots never hang, automatically following `omarchy.weather` in `~/.config/omarchy/shell.json`).
  - **Centered Gilded HUD (`MiddleEarth.qml`):** Centered translucent forest-slate header card (`rgba(21, 27, 26, 0.42)`) with uppercase spaced Lorien Gold date (`MONDAY • DECEMBER 14`) and `340×54` gilded pill password box above a dynamic spaced uppercase `$USER` label.
  - **Asymmetric Editorial (`MiddleEarthEditorial.qml`):** Lower-left editorial clock, vertical Lorien Gold (`#c8a261`) accent rule beside the day/date/weather stack, `300×48` gilded pill password box (`🔒 Password` placeholder + `Enter to unlock • Esc to clear` hint), top-left `◆ $USER · MIDDLE EARTH` status line, and top-right `🔒 LOCKED` badge.
- **Middle Earth Interactive States:** Translucent `#151b1a` glass password input with `2px` Lorien Gold (`#c8a261`) idle border & password dots, Bright Gold (`#e8c37e`) active/typing border, and Mordor Ember (`#d45122`) error border with shake feedback.

### Installing the Optional Lockscreens

```bash
# 1. Copy one or both designs into Lockscreen Explorer's custom designs directory
mkdir -p ~/.config/omarchy/lock-designs
cp lock-designs/MiddleEarth.qml ~/.config/omarchy/lock-designs/
cp lock-designs/MiddleEarthEditorial.qml ~/.config/omarchy/lock-designs/

# 2. Rescan custom designs in Lockscreen Explorer
omarchy-shell lock rescanDesigns

# 3. Activate your preferred variant:
omarchy-shell lock setDesign my-middleearth            # Centered Gilded HUD
omarchy-shell lock setDesign my-middleeartheditorial   # Asymmetric Bottom-Left Editorial

# Optional: preview either variant without locking (press Esc to close)
omarchy-shell lock previewDesign my-middleearth
omarchy-shell lock previewDesign my-middleeartheditorial
```

*(You can also pick **Middle Earth** or **Middle Earth Editorial** under **Custom** in Lockscreen Explorer's UI. Toggle 12h/24h time via **Settings → Clock** or `omarchy-shell lock setClockFormat 12|24`, and switch `°F`/`°C` via the `omarchy.weather` `"unit"` setting in `~/.config/omarchy/shell.json`.)*

---

## Extras

### Middle-Earth-Gold Cursor Theme (XCursor + Hyprcursor)

A custom Elven-inspired cursor set in [`cursors/Middle-Earth-Gold/`](cursors/Middle-Earth-Gold/) forged in deep forest-slate (`#151b1a`), antique Lorien Gold (`#c8a261`), Bright Gold highlights (`#e8c37e`), and Mordor Ember (`#d45122`) forbidden indicators. Ships with both **multi-size XCursor binaries** (`24`, `32`, `48` px + `index.theme`) for GTK/Qt/XWayland apps and **native SVG Hyprcursors** (`hyprcursors/*.hlc` + `manifest.hl`) for crisp HiDPI scaling on Hyprland, including an 8-frame rotating One-Ring wait/progress spinner.

<div align="center">
  <img src="assets/cursor-preview.webp" alt="Middle-Earth-Gold XCursor and Hyprcursor Theme Preview" width="100%" />
</div>

```bash
# 1. Install into your user icon/cursor directory
mkdir -p ~/.local/share/icons
cp -r cursors/Middle-Earth-Gold ~/.local/share/icons/

# 2. Apply immediately in Hyprland
hyprctl setcursor Middle-Earth-Gold 24

# 3. Persist across sessions:
#    In Omarchy 4.6+ (~/.config/hypr/envs.lua):
#      hl.env("XCURSOR_THEME", "Middle-Earth-Gold")
#      hl.env("HYPRCURSOR_THEME", "Middle-Earth-Gold")
#    Or in classic hyprland.conf:
#      env = XCURSOR_THEME,Middle-Earth-Gold
#      env = HYPRCURSOR_THEME,Middle-Earth-Gold
```

### Middle Earth Fastfetch Layout (White Tree of Gondor)

A custom Gold-and-Slate Fastfetch layout in [`fastfetch/`](fastfetch/) pairing a stylized **White Tree of Gondor & Seven Stars** inside a carved Moria arch ([`fastfetch/tree-of-gondor.txt`](fastfetch/tree-of-gondor.txt)) with a matching Middle Earth system summary ([`fastfetch/config.jsonc`](fastfetch/config.jsonc)) labeled **`Middle Earth for Omarchy • techaeris`**.

```bash
# Install the Middle Earth Fastfetch config & ASCII art
mkdir -p ~/.config/fastfetch
cp fastfetch/config.jsonc fastfetch/tree-of-gondor.txt ~/.config/fastfetch/

# Run Fastfetch
fastfetch

# Optional: also use the White Tree of Gondor as your Omarchy About logo
omarchy branding about ~/.config/fastfetch/tree-of-gondor.txt
```

### Custom ASCII Screensaver

A custom Lorien Gold & Ancient Slate UTF-8 block-art screensaver in [`screensaver/middle-earth.txt`](screensaver/middle-earth.txt) featuring a stylized Lone Mountain / Doors of Durin silhouette beneath a minimal One Ring celestial arc & Stars of Durin, paired with **`MIDDLE EARTH`** block typography sized cleanly for Omarchy 4.6+'s native screensaver without wrapping.

<div align="center">
  <img src="assets/screensaver-preview.webp" alt="Middle Earth — Lorien Gold & Ancient Slate Custom ASCII Screensaver Preview" width="100%" />
</div>

```bash
mkdir -p ~/.config/omarchy/branding
cp screensaver/middle-earth.txt ~/.config/omarchy/branding/screensaver.txt
omarchy launch screensaver force
```

### Discord / Vencord Theme

A self-contained [`vencord.theme.css`](vencord.theme.css) theme file (compatible with **Vencord**, **Vesktop**, and **BetterDiscord**, with zero external `@import` dependencies) is included at the repository root to bring **Middle Earth**'s deep forest slate and Golden Lorien palette to Discord.

1. Drop [`vencord.theme.css`](vencord.theme.css) into your Discord client's `themes/` folder (for example `~/.config/vesktop/themes/`, `~/.config/Vencord/themes/`, or `~/.config/BetterDiscord/themes/`):
   ```bash
   # Example for Vesktop (adjust path for Vencord or BetterDiscord)
   mkdir -p ~/.config/vesktop/themes
   cp vencord.theme.css ~/.config/vesktop/themes/middle-earth.theme.css
   ```
2. Open Discord/Vesktop → **Settings → Themes** (or **Vencord → Themes**) and enable **Middle Earth**.

---

## Installation

### Option 1: Full Installer Script (Recommended — includes Hyprland shadows/blur, multi-monitor adapter, GTK 3/4 hook & Strata palette)

```bash
git clone https://github.com/techaeris/omarchy-theme-middle-earth.git
cd omarchy-theme-middle-earth
./install.sh
omarchy theme set "Middle Earth"
```

### Option 2: Native Omarchy 4.6 One-Line Theme Install

```bash
omarchy theme install https://github.com/techaeris/omarchy-theme-middle-earth
```

*(Note: For security, `omarchy theme install` omits `.lua` files from cloned repositories and regenerates `hyprland.lua` automatically from `colors.toml`. Use Option 1 if you also want the custom stone blur/shadow `hyprland.lua`, the GTK 3/4 sync hook, and the standalone Strata palette installed automatically.)*

### Cycling Wallpapers

- Press **`Super + Ctrl + Space`** to open Omarchy's visual background carousel switcher.
- Run **`omarchy theme bg next`** (or bind it to `Super + Alt + W` in `~/.config/hypr/bindings.lua`) to cycle through all 60 wallpapers.

### Using Tern?

This theme works automatically with **[Omarchy for Tern](https://github.com/acrogenesis/tern-omarchy)** by [@acrogenesis](https://github.com/acrogenesis). Install the plugin once inside Tern and it will sync your tabs, sidebar, cursor, selection, and all 16 ANSI colors live whenever you switch Omarchy themes:

```bash
tern plugin install github.com/acrogenesis/tern-omarchy
```

---

## Artwork Attribution & Credits

- **Scenic Middle-earth Landscape Paintings & Double-Exposure Character Artworks (4 Panoramas, 19 Single-Scene Landscapes, 1 Widescreen Gondor Landscape & 20 Double-Exposure Character Wallpapers):** The scenic Middle-earth landscape paintings (`middle_earth_pan_1–4.jpg`, `middle_earth_single_01–19.jpg`, and `gondor-dogan.jpg`, which also inspired this theme's color palette) and the double-exposure Middle-earth character artworks (`aragorn-dogan.png` through `witch-king-dogan.png`) were created by **Dogan Ural**. Every wallpaper featuring Dogan Ural's work was carefully framed to preserve 100% of the original artwork, scene titles, and artist credits uncropped and unobstructed. Please follow and support Dogan Ural's incredible work on X: **[https://x.com/doganuraldesign](https://x.com/doganuraldesign)**
- **Custom Character & Emblem Wallpapers (14 Character Portraits & 2 Theme Emblems):** The additional Fellowship of the Ring, rulers, and creatures/foes character wallpapers (`aragorn.jpg` through `witch-king.jpg`), along with the Middle Earth Omarchy Theme emblem wallpapers (`middle-earth-omarchy-theme-built-by-techaeris.jpg` and `techaeris.png`), are custom designs created specifically for this theme.

---

## License

- **Theme & Bundled Assets ([MIT License](LICENSE)):** Theme configuration files, color palette definitions, CSS/TOML/Lua stylesheets, hooks, scripts, Lockscreen Explorer presets (`lock-designs/`), `Middle-Earth-Gold` cursors (`cursors/Middle-Earth-Gold/`), and `fastfetch` art (`fastfetch/`) are released under the **MIT License** ([`LICENSE`](LICENSE)).
- **Wallpaper Attribution:** Wallpaper artwork featuring or inspired by the illustrations of **Dogan Ural** ([`@doganuraldesign`](https://x.com/doganuraldesign)) is included for personal desktop customization with full artist credit. All rights to both the scenic Middle-earth landscape paintings and the double-exposure Middle-earth character artworks featured in this repository belong exclusively to **Dogan Ural**.
