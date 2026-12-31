# GRUB Customisation (24-Theme Rotating Pack)

A custom **24-theme rotating GRUB 2.14 theme pack** built for **1366×768** (Dell Inspiron 3542, Ubuntu/Xubuntu dual-boot with Windows). Themes rotate automatically on every Ubuntu boot via a **real directory** at `/boot/grub/themes/active` (atomically swapped by `grub-theme-rotate.service`, *not* a symlink — because `grub-mkrelpath` dereferences symlinks when `update-grub` runs and would otherwise hardcode one theme into `grub.cfg`).

## Themes (24)

- **Percy Jackson:** `pjo-trident` (water-only wipe, metal tips protected), `pjo-zeus` (plasma-only wipe)
- **Harry Potter:** `hp-patronus`
- **Demon Slayer:** `ds-squad`, `ds-zenitsu`, `ds-rui`
- **Solo Leveling:** `sl-jinwoo`
- **Lost in Space:** `lis-will`
- **Pokémon:** `poke-gengar` (static creepy Lavender Tower ASCII, zero animation), `poke-pika-bolt`
- **Marvel / Avengers:** `avengers-ironman`, `avengers-snap`, `avengers-iron-spider`, `spidey-moon`, `avengers-doom`, `avengers-group`, `avengers-gold-3d`, `avengers-endgame`, `wanda-vision`, `marvel-moonknight`
- **Lilo & Stitch:** `stitch-stars`
- **Pixar / Coco:** `coco-marigold`
- **HackerDen Originals:** `hackerden-term-v3`, `hackerden-term-v4`

## Install

```bash
sudo bash install.sh
```

## Manage Rotation

```bash
sudo grub-theme-rotate --list          # Show all themes & which one is queued next
sudo grub-theme-rotate pjo-zeus        # Queue a specific theme for the next boot
sudo grub-theme-rotate                 # Advance manually to the next theme
```

## GRUB 2.14 Notes

- **Reverse Canvas Z-Order:** GRUB 2.14's root `canvas` renders `theme.txt` blocks in **reverse order** (first block = topmost/front, last block = bottommost/back). All `theme.txt` files here are ordered accordingly so stencils mask `progress_bar` / `circular_progress` widgets properly.
- **1 Hz Tick Rate:** GRUB 2's `__timeout__` updates once per integer second (1 fps). You cannot raise the frame rate past 1 Hz inside GRUB itself.
  - **Everyday use:** `GRUB_TIMEOUT=10` to `15`
  - **Showing off animations:** `GRUB_TIMEOUT=20` to `30` (smoother smaller pixel jumps per tick)
- **Strict Syntax:** Integer pixel coordinates only (no floats, no single-line `{ ... }` blocks).

## Repo Layout

- `themes/` — all 24 ready-to-install GRUB theme folders
- `grub-theme-rotate` — CLI helper to list, advance, or pin the next-boot theme
- `grub-theme-rotate.service` — `systemd` oneshot unit that rotates on each boot
- `install.sh` — self-contained installer
- `previews/gifs/` — preview GIFs for all 24 themes
- `wallpaper_9x16.png` — standalone Wanda & Vision phone wallpaper
