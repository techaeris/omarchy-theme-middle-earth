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

- **Hyprland & Terminals (Auto-generated from [`colors.toml`](colors.toml)):** Native Omarchy 4.6 active/inactive borders and full 16-color + selection/cursor palettes for **Ghostty**, **Alacritty**, **Foot**, and **Kitty**.
- **Omarchy 4.6 Shell ([`shell.toml`](shell.toml)):** Skins the top bar, app launcher, Omarchy menu, notifications, OSD, polkit dialogs, carousel background switcher, and lockscreen with dark forest-slate surfaces, Elven silver borders, and Lorien gold focus rings.
- **GTK 3 & GTK 4 ([`gtk.css`](gtk.css)):** Cohesive dark forest-slate window backgrounds, raised stone cards, river-teal selections, and gold accents across GTK apps and dialogs.
- **File Managers (Strata & Flea):** Full live **Omarchy Quattro** theme sync out of the box for both **Strata** and **Flea**, plus a standalone [`strata.toml`](strata.toml) custom palette for Strata's theme library.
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

| Background Switcher (49 Wallpapers) | Strata File Manager & Ghostty Terminal |
| :---: | :---: |
| ![Background Switcher](assets/screenshots/screenshot-03.png) | ![Strata and Ghostty](assets/screenshots/screenshot-04.png) |

<div align="center">
  <img src="assets/screenshots/screenshot-05.png" alt="Ghostty Fastfetch with Middle Earth Palette" width="88%" />
  <br />
  <em>Ghostty + fastfetch showcasing the active Middle Earth Omarchy 4.6 palette</em>
</div>

### Wallpaper Flavors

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

## Wallpaper Collection (`49 × 2880×1800` 16:10 Wallpapers)

Every wallpaper in [`backgrounds/`](backgrounds/) is mastered at crisp `2880×1800` (16:10) with **zero cropping** so every vertical detail, scene title, and original artist credit remains 100% intact on both 16:10 laptops and 16:9 external monitors.

### 4 Five-Panel Panoramic Montages (All 20 Scenes)
Each panorama arranges five portrait paintings side-by-side separated by thin carved stone and antique gold filigree dividers placed strictly outside the panel bounds:

1. `middle_earth_pan_1.jpg` — **Argonath · Bree · Caradhras · Doors of Durin · Edoras**
2. `middle_earth_pan_2.jpg` — **Esgaroth · Fangorn · Grey Havens · Helm's Deep · Isengard**
3. `middle_earth_pan_3.jpg` — **Khazad-Dûm · Lothlórien · Minas Morgul · Minas Tirith · Mordor**
4. `middle_earth_pan_4.webp` — **Moria · Mount Doom · Pelennor Fields · Rivendell · The Shire**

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
- `techaeris.webp` — **Techaeris · Middle Earth Omarchy Community Theme Emblem** (centered emerald phoenix crest inside the Doors-of-Durin Arch & golden White Tree on deep forest-slate stone, `2880×1800`)

### 3 Custom Middle-earth Character Wallpapers (`2880×1800`)
Custom creature and character artwork framed in antique gold Elven corner borders over deep forest-slate stone with chiseled `MIDDLE EARTH` typography and lore titles:

| File | Character | Layout |
| :--- | :--- | :--- |
| `balrog.jpg` | **The Balrog** | Artwork Left · Typography Right |
| `gollum.jpg` | **Gollum** | Artwork Right · Typography Left |
| `witch-king.jpg` | **The Witch-king** | Artwork Left · Typography Right |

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

---

## Installation

### Native Omarchy 4.6 One-Line Theme Install

```bash
omarchy theme install https://github.com/techaeris/omarchy-theme-middle-earth
```

*(Built on Omarchy 4.6's native `colors.toml` template engine with zero `.lua` or terminal overrides—`omarchy theme install` installs the full palette, shell styling, and all 49 wallpapers cleanly out of the box.)*

### Cycling Wallpapers

- Press **`Super + Ctrl + Space`** to open Omarchy's visual background carousel switcher.
- Run **`omarchy theme bg next`** (or bind it to `Super + Alt + W` in `~/.config/hypr/bindings.lua`) to cycle through all 49 wallpapers.

---

## Artwork Attribution & Credits

- **Scenic Middle-earth Landscape Paintings & Double-Exposure Character Artworks (4 Panoramas, 19 Single-Scene Landscapes, 1 Widescreen Gondor Landscape & 20 Double-Exposure Character Wallpapers):** The scenic Middle-earth landscape paintings (`middle_earth_pan_1–3.jpg`, `middle_earth_pan_4.webp`, `middle_earth_single_01–19.jpg`, and `gondor-dogan.jpg`, which also inspired this theme's color palette) and the double-exposure Middle-earth character artworks (`aragorn-dogan.png` through `witch-king-dogan.png`) were created by **Dogan Ural**. Every wallpaper featuring Dogan Ural's work was carefully framed to preserve 100% of the original artwork, scene titles, and artist credits uncropped and unobstructed. Please follow and support Dogan Ural's incredible work on X: **[https://x.com/doganuraldesign](https://x.com/doganuraldesign)**
- **Custom Character & Emblem Wallpapers (3 Character Artworks & 2 Theme Emblems):** The additional creature/foe wallpapers (`balrog.jpg`, `gollum.jpg`, and `witch-king.jpg`), along with the Middle Earth Omarchy Theme emblem wallpapers (`middle-earth-omarchy-theme-built-by-techaeris.jpg` and `techaeris.webp`), are custom designs created specifically for this theme.

---

## License

- **Theme & Bundled Assets ([MIT License](LICENSE)):** Theme configuration files, color palette definitions, CSS/TOML stylesheets, `Middle-Earth-Gold` cursors (`cursors/Middle-Earth-Gold/`), and `fastfetch` art (`fastfetch/`) are released under the **MIT License** ([`LICENSE`](LICENSE)).
- **Wallpaper Attribution:** Wallpaper artwork featuring or inspired by the illustrations of **Dogan Ural** ([`@doganuraldesign`](https://x.com/doganuraldesign)) is included for personal desktop customization with full artist credit. All rights to both the scenic Middle-earth landscape paintings and the double-exposure Middle-earth character artworks featured in this repository belong exclusively to **Dogan Ural**.
