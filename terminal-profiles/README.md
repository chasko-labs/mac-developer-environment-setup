# terminal-profiles

Current standard: Apple Terminal.app, `Basic` (default) + `catppuccin-mocha`.
Full mapping, import steps, and shell notes: [`docs/terminal-standard.md`](../docs/terminal-standard.md).

The nine `*.terminal` files are exported per-task profiles (2026-11-29).
Import with `open *.terminal`, then Shell > New Window > profile name.

`starship-copy.toml` is the simple single-line Catppuccin prompt kept as a
baseline reference. The warm/cool powerlines moved to
[`archive/legacy-starship-powerlines-2025/`](../archive/legacy-starship-powerlines-2025/).
The old `rocm-ssh` SSH-profile + `ssh()` wrapper pattern from 2025 remains a
good template if per-host profiles are ever wanted.
