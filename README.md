# orca-config

Two themes for [Orca](https://orca.build), shipped as one plugin. Each theme
has three parts: an **app theme**, a **terminal palette**, and an
**OpenCode chat TUI theme** for the agent chat panes.

## Archmages

![Archmages theme](docs/archmages.png)

Yellow on dark red, from the Archmages Hugo site palette and tuned for
saturated colors. Built for a partially colorblind user who prefers strong
lightness separation over muted tones.

## Phosphor CRT

![Phosphor CRT theme](docs/phosphor-crt.png)

Bright green (`#39ff5c`) on dark greenish gray (`#121712`), for the old
green-phosphor CRT look. Pair it with the **VT323** font in Orca's settings
for terminal and chat panes; theme files cannot set fonts.

## Install

```sh
orca plugin install chumpalump/orca-config
```

Then in Orca: **Settings > Appearance** - pick **Archmages** or
**Phosphor CRT** as the dark theme, and the matching **Terminal** theme.
Restart Orca once.

For the chat panes too (theme file + preferences), run the bundled
`setup.sh`, or do it by hand:

```sh
theme=archmages   # or: crt
mkdir -p ~/.config/opencode/themes
curl -fsSL https://raw.githubusercontent.com/chumpalump/orca-config/main/opencode/themes/$theme.json \
  -o ~/.config/opencode/themes/$theme.json
printf '{"theme":"%s"}' "$theme" > ~/.local/state/opencode/kv.json
```

Two things select the chat theme, and the saved preference wins:

- `~/.config/opencode/cli.json` sets the theme for the opencode TUI.
- `~/.local/state/opencode/kv.json` stores your `/themes` pick, which
  silently overrides `cli.json` - if links render ANSI-blue, it says
  `system` there.

After changing chat theme files, relaunching Orca is not enough: it
reattaches the existing chat TUI process. Kill the pane so it respawns:

```sh
pkill -f "opencode --standalone --session"
```

## Known limitation

Chat pane link color is painted by Orca's native chat renderer; no theme
file can change it today. Everything else applies fully.

Colors live in the theme files: `themes/` (app), `terminal/` (ANSI),
`opencode/themes/` (chat TUI).
