---
name: pick-ui-library
description: Use when choosing a UI library, component kit or frontend dependency, when building a dialog, sheet, menu, toast, chart, animation, drag and drop or long list, or when starting a new frontend project.
---

# Pick a UI Library

Recommend one answer per task, matched to the app's real stack. Adapted from Emil Kowalski's `pick-ui-library` (MIT, see LICENSE), whose list assumes React.

## Steps
1. Name the task, not the library the user mentioned. "A dropdown" is a menu or select task.
2. Read `UI.md` and `UI-APP.md` at the repo root.
3. Detect the stack: React in `package.json`, a bundler or none, service worker, minimum iOS/browser.
4. Check what exists: native element, shared helper in the app, installed package. If one covers the task, use it and stop.
5. Pick from the matching table in `UI.md` ("plain JavaScript" or "React"). One recommendation, one sentence of reason.
6. Before installing, verify on the registry: current version, license, last release, deprecation notice, browser support. Ask before adding the dependency.
7. Wire it up the app's way:
   - Bundler: install a pinned version and import it from a module the bundler processes.
   - No bundler: vendor one pinned ES module build into the app's `vendor/` folder with its license.
   - Offline app: add the file to the service worker cache and bump the cache name.
8. Verify with the "Done means" list in `UI.md`.

## Extra React picks
| Task | Library |
| --- | --- |
| Live, time-scrolling chart | Liveline |
| Control panel for tweaking values | Leva |
| Animated text | torph |
| Theme switching in Next.js | next-themes |

## Any stack
| Task | Library |
| --- | --- |
| 3D globe | Cobe |
| Syntax highlighting | Shiki |
| Social preview images | Satori |

## Mismatches to catch
- A React package proposed for a plain JavaScript app: use the plain table.
- A hand-built `div` modal or dropdown: native `<dialog>` or `popover`, or Base UI in React.
- A second toast helper or component kit: reuse the first.
- A library added for a hover or fade: CSS is enough.
- Vaul for a new drawer: use Base UI Drawer or `<dialog>`.

## Not covered
Say it is outside the approved list, give one recommendation with the checks from step 6, and offer to add it to `UI.md`.
