#!/bin/sh
# Copy ui-core's UI.md and skills into an app repo.
#   scripts/sync-into-app.sh /path/to/app
set -e
APP="${1:?usage: sync-into-app.sh /path/to/app}"
HERE="$(cd "$(dirname "$0")/.." && pwd)"
SHA="$(git -C "$HERE" rev-parse --short HEAD 2>/dev/null || echo unknown)"
{ printf '<!-- Synced from Radman71/ui-core@%s. Edit it there, not here. -->\n' "$SHA"; cat "$HERE/UI.md"; } > "$APP/UI.md"
mkdir -p "$APP/.claude/skills"
for d in "$HERE"/skills/*; do
  name="$(basename "$d")"
  rm -rf "$APP/.claude/skills/$name"
  cp -R "$d" "$APP/.claude/skills/$name"
done
echo "Synced ui-core@$SHA into $APP"
