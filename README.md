# Mythic Solitude

Mythic Solitude draws from classical sculpture and deep chiaroscuro, pairing near-black surfaces with marble text and muted bronze accents. It is a community-made dark theme for a calm, monumental workspace.

![Mythic Solitude preview](preview.png)

> The preview was captured on Omarchy 3.8.4. The translucent Waybar shown is a
> separate user customization and is not installed by this repository.

## Install

Installation replaces any existing local theme with the same slug and applies
the downloaded theme immediately. Back up local modifications before running:

```bash
omarchy theme install https://github.com/cai0baa/omarchy-mythic-solitude-theme.git
```

Cycle through the included wallpapers with:

```bash
omarchy theme bg next
```

## Portrait monitors

Each painting has a matching vertical PNG in `portraits/`. On mixed-orientation
desktops, the optional Omarchy background plugin selects the matching edition
for each display. [Per-monitor setup](https://github.com/cai0baa/omarchy-cobalt-current-theme/tree/main/extras/portrait-background).

## Palette

| Property | Value |
| --- | --- |
| Mode | Dark |
| Background | `#0B0C0D` |
| Foreground | `#E7E1D7` |
| Accent | `#B28B69` |
| Foreground/background contrast | 15.06:1 |
| Accent/background contrast | 6.33:1 |
| Minimum red/green/yellow separation | ΔE76 29.3 |

The palette exceeds the project targets of 4.5:1 for foreground text and 3:1
for accents against the theme background.

## Included

- `colors.toml`, used by Omarchy to generate application-specific themes
- 3 impasto paintings, each with a 3840 × 2160 landscape and a 2160 × 3840 portrait edition. The default is `backgrounds/00-anchor.png`
- `icons.theme`
- `neovim.lua` with Aether-powered Neovim integration

Tested with Omarchy 3.8.4.

## The Impasto Collection

**Seven tactile palettes. One painted desktop.**

| Theme | Mode |
| --- | --- |
| [Porcelain Motion](https://github.com/cai0baa/omarchy-porcelain-motion-theme) | Light |
| [Cobalt Current](https://github.com/cai0baa/omarchy-cobalt-current-theme) | Dark |
| [Verdant Velocity](https://github.com/cai0baa/omarchy-verdant-velocity-theme) | Dark |
| [Riviera Daylight](https://github.com/cai0baa/omarchy-riviera-daylight-theme) | Light |
| [Ember Horizon](https://github.com/cai0baa/omarchy-ember-horizon-theme) | Dark |
| [Electric Nocturne](https://github.com/cai0baa/omarchy-electric-nocturne-theme) | Dark |
| [Mythic Solitude](https://github.com/cai0baa/omarchy-mythic-solitude-theme) | Dark |

## Artwork and AI disclosure

The wallpaper artwork was generated for Caio Gastal Peter with OpenAI
gpt-image 2.0, then curated and packaged as part of **The Impasto Collection**.
The 4K editions use super-resolution. Each file in `backgrounds/` has a matching
vertical edition of the same name in `portraits/` for portrait displays.
See [WALLPAPERS.md](WALLPAPERS.md) for attribution and reuse terms.

## Licenses

- Configuration, source, and documentation: [MIT](LICENSE)
- `backgrounds/*.png`, `portraits/*.png` and `preview.png`:
  [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/), with the full
  [license text](LICENSE-ASSETS) and attribution details in
  [WALLPAPERS.md](WALLPAPERS.md)

This is an independent community project and is not affiliated with or
endorsed by the Omarchy project, OpenAI, or any brand that may be depicted in
the artwork.
