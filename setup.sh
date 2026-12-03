#!/usr/bin/env bash
# Archmages theme — full setup for a new machine.
# App theme + terminal theme (Orca plugin), chat TUI theme, and the
# theme preferences that make chat panes actually use it.
set -euo pipefail

ORCA="${ORCA_CLI_COMMAND:-orca}"
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# 1. Orca plugin: app theme + terminal palette (content-only, no approval)
"$ORCA" plugin install "$DIR" --json >/dev/null

# 2. Chat pane (opencode TUI) theme file
mkdir -p ~/.config/opencode/themes
cp "$DIR/opencode/themes/archmages.json" ~/.config/opencode/themes/archmages.json

# 3. Select it for the terminal client (merge, keep the rest)
python3 - <<'EOF'
import json, os
p = os.path.expanduser('~/.config/opencode/cli.json')
try:
    with open(p) as f:
        cfg = json.load(f)
except Exception:
    cfg = {}
cfg.setdefault('$schema', 'https://opencode.ai/v2/cli.json')
cfg['theme'] = {'name': 'archmages', 'mode': 'dark'}
with open(p, 'w') as f:
    json.dump(cfg, f, indent=2)
    f.write('\n')

# 4. IMPORTANT: the saved /themes preference overrides cli.json.
# If it says "system", chat panes ignore the theme above.
sp = os.path.expanduser('~/.local/state/opencode/kv.json')
try:
    with open(sp) as f:
        kv = json.load(f)
except Exception:
    kv = {}
if kv.get('theme') in (None, 'system'):
    kv['theme'] = 'archmages'
    with open(sp, 'w') as f:
        json.dump(kv, f)
EOF

echo "Installed. Pick Archmages + Archmages Terminal in Settings -> Themes."
echo "Restart Orca. If chat links look wrong, kill any 'opencode --standalone --session'"
echo "processes - relaunching Orca reattaches the old ones without re-reading the theme."
