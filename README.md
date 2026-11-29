# ui-core

One design library and UI rule set for all of J's apps (Forge, and the others).

| File | What it is |
| --- | --- |
| `UI.md` | Shared UI rules and approved libraries. The source of truth. |
| `skills/` | UI skills Claude uses: `pick-ui-library`, `frontend-design`, `mobile-native`, `web-design-guidelines` (sources and licenses in `skills/SOURCES.md`). |
| `scripts/sync-into-app.sh` | Copies `UI.md` and `skills/` into an app repo. |

## How apps use it
Each app keeps:
- a synced copy of `UI.md` and `.claude/skills/` (cloud builds and Claude sessions read the app repo, so the copy must live there),
- its own `UI-APP.md` (stack, tokens, limits),
- `CLAUDE.md` importing `@UI.md` and `@UI-APP.md`.

To update every app after changing this repo, run from the app repo:

```sh
scripts/sync-ui-core.sh        # pulls the latest ui-core into UI.md and .claude/skills
```

## On your Mac (every project, including new ones)
Clone this repo to `~/Projects/ui-core`, then add one line to `~/.claude/CLAUDE.md`:

```
@~/Projects/ui-core/UI.md
```

Every Claude Code session on the Mac then loads the shared rules, even in a project that has no copy yet.

## Changing the rules
Edit `UI.md` here (open a PR), then run the sync script in each app. Do not edit an app's copy of `UI.md`.
