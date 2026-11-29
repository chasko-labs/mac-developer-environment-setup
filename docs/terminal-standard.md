# Terminal standard (2026-11-29)

Apple Terminal.app is the standard. Ghostty was removed and stays removed.
iTerm2 was never adopted. `Basic` is the default profile; `catppuccin-mocha`
is the dark alternate. Both are untouched by the per-task set below.

## Per-task profiles

Nine profiles, one per task. Each is a `catppuccin-mocha` clone with its own
background tint, cursor color, and window/tab title — aesthetics only, no
startup commands, no landing directories, no project preloading.

| Profile | File | Background | Cursor |
|---|---|---|---|
| Sports Analytics | `Sports-Analytics.terminal` | deep green | neon green |
| AI Harness | `AI-Harness.terminal` | deep violet | lavender purple |
| Image Generation | `Image-Generation.terminal` | plum | pink |
| Blender | `Blender.terminal` | espresso orange | amber |
| File Organization | `File-Organization.terminal` | slate blue-gray | ice blue |
| Websites | `Websites.terminal` | ocean navy | cyan |
| Writing | `Writing.terminal` | warm charcoal | gold |
| Chrome Extension | `Chrome-Extension.terminal` | deep teal | teal |
| Learning | `Learning.terminal` | indigo | periwinkle |

All use JetBrainsMono Nerd Font 14, 110x32, light tinted text. The window/tab
title shows the task name. Profiles were built 2026-11-29 via AppleScript
(`make new settings set` + per-profile colors) and exported with
`defaults export`; see `.terminal` files in `terminal-profiles/`.

## Background images

Each profile (including `Basic` and `catppuccin-mocha`) has a generated
background in `terminal-profiles/backgrounds/` (1920x1200 JPEG). Images were
made with the Muse image API, then treated with Pillow: fit + slight blur,
68% blend toward the profile's solid background color, radial vignette to
near-black edges. Mean luminance 17-28/255, so light text stays readable.
`BackgroundImagePath` in each `.terminal` file points at its image by
absolute path.

Quirk: importing a `.terminal` file names the profile from the *filename*,
ignoring the internal name key (and colliding imports gain a ` 1` suffix —
delete the original first). Live profile names were re-titled with spaces
after import; filenames stay dashed for shell sanity.

## Import

Double-click a `.terminal` file, or run from this repo root:

```sh
open terminal-profiles/*.terminal
```

Then open a task terminal via Shell > New Window > profile name.

## Shell

Canonical zsh lives in `chasko-labs/dotfiles-ops/zsh/` (`workon-*` helpers,
Volta-first PATH, starship/zoxide/fzf/direnv, eza/bat aliases). The
`zshrc-copy` in this repo is a historical backup. The 2025 `gt-*` Ghostty
aliases are gone with Ghostty; nothing here reintroduces them.
