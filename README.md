# riceConfigs

Configuration files for my macOS desktop setup ("rice"): a tiling window
manager and a see-through terminal. Three files, one per tool.

| File | Tool | What it sets up |
| --- | --- | --- |
| `aerospace.toml` | [AeroSpace](https://github.com/nikitabobko/AeroSpace), an i3-style tiling window manager for macOS | Tiling layout, gaps and keyboard shortcuts |
| `wezterm.lua` | [WezTerm](https://wezfurlong.org/wezterm/), a GPU-accelerated terminal | Font, colours, transparency and three windows that open on launch |
| `config.jsonc` | An earlier AeroSpace-style layout file | A BSP layout with gaps and a `ctrl+alt` modifier; see the note below |

## aerospace.toml

Windows tile automatically. The layout is flattened and normalised, with
10 px gaps inside and around the screen. AeroSpace does not start at login,
and the mouse moves to the centre of a monitor when focus moves there.

Shortcuts in the main mode, all on the Option (`alt`) key:

| Keys | Action |
| --- | --- |
| `alt-h/j/k/l` | Focus the window to the left, below, above or right |
| `alt-shift-h/j/k/l` | Move the focused window in that direction |
| `alt-/` | Tiles layout, toggling horizontal and vertical |
| `alt-,` | Accordion layout, toggling horizontal and vertical |
| `alt-shift--` and `alt-shift-=` | Shrink or grow the focused window |
| `alt-1` to `alt-9`, `alt-<letter>` | Switch to that workspace (every letter except H, J, K and L, which are taken by focus) |
| `alt-shift-<number or letter>` | Send the focused window to that workspace |
| `alt-tab` | Jump back to the previous workspace |
| `alt-shift-tab` | Move the current workspace to the next monitor |
| `alt-shift-;` | Enter service mode |

Service mode, for one action and then back to the main mode:

| Key | Action |
| --- | --- |
| `esc` | Reload the config |
| `r` | Reset the layout (flatten the workspace tree) |
| `f` | Toggle the focused window between floating and tiling |
| `backspace` | Close every window except the focused one |
| `alt-shift-h/j/k/l` | Join the focused window with its neighbour in that direction |

AeroSpace reads this file from `~/.aerospace.toml` or
`~/.config/aerospace/aerospace.toml`.

## wezterm.lua

- JetBrainsMono Nerd Font at 13.5 pt.
- Starts from the built-in Solarized Dark scheme, then overrides the
  background to black and the text to pink (`#F8C8DC`).
- The window is 50% transparent with a macOS background blur of 30, and the
  tab bar is hidden.
- On launch it opens three windows and runs `fastfetch` (system info), `htop`
  (processes) and `tty-clock -c -s -C 7` (a centred clock with seconds) in
  them. Those three programs and the font have to be installed separately.

WezTerm reads this file from `~/.wezterm.lua` or
`~/.config/wezterm/wezterm.lua`.

## config.jsonc

A short JSON file with a `ctrl+alt` modifier, a `bsp` (binary space
partitioning) layout, 10 px screen margins and 8 px inner and 6 px outer gaps.
On my machine it sits in `~/Library/Application Support/Aerospace/`.
AeroSpace itself only reads the TOML file above, so this file has no effect on
it. `aerospace.toml` is the config in use.
