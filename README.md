# Orca config — Archmages theme

Yellow-on-dark-red color scheme for [Orca](https://orca.build), taken from the
Archmages Hugo site palette and tuned for saturated colors.

One Orca plugin ships the **app theme** and the **terminal palette**; a
separate OpenCode theme file styles the **agent chat panes** (the embedded
opencode TUI).

## Phosphor CRT theme (0.2.0+)

Bright green (`#39ff5c`) on dark greenish gray (`#121712`), built for the
old green-phosphor CRT terminal look. Same surfaces as Archmages: app theme
**Phosphor CRT**, terminal palette **Phosphor CRT Terminal**, and the
OpenCode chat TUI theme `crt` (same two-preference dance as above, with
`crt` in place of `archmages`).

### CRT font

Theme files cannot set fonts. Install **VT323** (already in `~/Library/Fonts`
if this machine ran the theme setup) and pick it in Orca's settings for the
terminal and chat panes. Scanline/glow effects are not expressible in theme
JSON either; the palette carries the CRT look.

## Install

On any machine with Orca and its CLI:

```sh
orca plugin install chumpalump/orca-config   # app theme + terminal palette
```

Then in Orca: **Settings → Themes** → pick **Archmages** (app) and
**Archmages Terminal** (terminal panes), and restart Orca once.

### Agent chat panes (opencode TUI)

Chat panes are an embedded opencode TUI. Two things select its theme, and
**the saved preference wins**:

- `~/.config/opencode/cli.json` → `"theme": {"name": "archmages", "mode": "dark"}`
- `~/.local/state/opencode/kv.json` → `{"theme": "archmages"}` — a previous
  `/themes` pick saved `system` here, which silently overrode cli.json
  (links rendered ANSI-blue forever until this was changed).

Fetch the theme file and apply both:

```sh
mkdir -p ~/.config/opencode/themes
curl -fsSL https://raw.githubusercontent.com/chumpalump/orca-config/main/opencode/themes/archmages.json \
  -o ~/.config/opencode/themes/archmages.json
printf '{"theme":"archmages"}' > ~/.local/state/opencode/kv.json
```

Or run the bundled `setup.sh` (does all of the above plus the plugin install).

### Stale chat renders

Relaunching Orca *reattaches* the existing chat TUI process — it does not
re-read theme files. After changing theme files, kill the pane so it
respawns fresh:

```sh
pkill -f "opencode --standalone --session"
```

## Font size

Orca stores font size in its internal settings database — it is not part of
this repo. Set it once per machine in Orca's Settings.

## Palette

| Role | Color |
| --- | --- |
| Background (dark red) | `#2e0b07` |
| Raised surfaces (cards, hover) | `#3f120c` / `#4d1810` |
| Dim surfaces (popover, input, editor) | `#1f0705` |
| Text (site yellow) | `#ffd43b` |
| Muted text | `#b08a6a` |
| Border | `#5f2313` |
| Primary accent (orange) | `#ff7a18` |
| Highlight (site yellow) | `#ffd43b` |

### Terminal ANSI

| Color | Normal | Bright |
| --- | --- | --- |
| Black | `#33150e` | `#b08a6a` |
| Red | `#ff5f4d` | `#ff7a6b` |
| Green | `#8bb873` | `#a8cc8f` |
| Yellow | `#ffd43b` | `#ffe878` |
| Blue | `#4a86c8` | `#74a5de` |
| Magenta | `#9a6fd0` | `#ad88df` |
| Cyan | `#429e97` | `#64b9b1` |
| White | `#f0d478` | `#f5e9d7` |

Cursor: `#ffd43b` · Foreground: `#ffd43b` · Background: `#2e0b07`

## Known limitation

Chat pane **link color** (the underlined blue on bare URLs) is painted by
Orca's native chat renderer itself — it does not come from the app theme, the
terminal theme (whose schema has no link key), or the chat TUI theme (which
terminal panes render yellow correctly). No theme file can change it today;
Orca needs to expose a link-color token for that. Everything else about this
theme applies fully.

- Designed for a partially colorblind user who prefers saturated colors:
  strong lightness separation instead of muted tones.
- Source palette: Archmages Hugo site
  (`themes/archmages/assets/css/main.css` in the site repo).
