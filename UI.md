# UI Core

Shared UI rules for every app and library. **Source of truth: `Radman71/ui-core`.** Each app keeps a synced copy (`scripts/sync-ui-core.sh` in the app) and its own `UI-APP.md` for app specifics. Edit this file in ui-core, never in an app copy.
Reviewed: 2026-11-29.

## Precedence
1. The user's current request.
2. Data-safety and workflow rules in `AGENTS.md`.
3. `UI-APP.md`: tokens, components, platform limits, known exceptions.
4. This file.
5. Third-party skills. Their taste advice never overrides 1-4.

## Before writing UI
1. Read `UI-APP.md`. No such file (new project): create it with stack, tokens, shared components and minimum browser/OS.
2. Detect the stack from `package.json` and the entry HTML. React libraries do not go into non-React apps, and an app is never moved to a framework without approval.
3. Need a dependency or a new kind of component? Use the `pick-ui-library` skill.

## Build rules
**Consistency**
- Reuse existing tokens and components. Add a token before repeating a raw color, radius or font.
- Cover empty, loading, error, offline and long-content states.
- Plain labels that name the action ("Save session"). Errors say what to do next.

**Accessibility**
- Semantic elements first: `button` for actions, `a` for navigation. No clickable `div`.
- Every control has a visible label or `aria-label`; decorative icons are `aria-hidden`.
- Visible `:focus-visible` style. Dialogs trap focus, close on Escape and return focus.
- Announce toasts and async results with `aria-live="polite"`.
- Text contrast at least 4.5:1 (3:1 for large text). Never rely on color alone.
- Do not add `maximum-scale=1` or `user-scalable=no`.

**Touch and mobile**
- Touch targets at least 44x44 px. Inputs at least 16px text.
- Pad fixed bars and sheets with `env(safe-area-inset-*)`.
- Hover styles sit inside `@media (hover: hover) and (pointer: fine)`.
- Gestures and drag need a tap and keyboard alternative.

**Motion and performance**
- Animate `transform` and `opacity`; no `transition: all`.
- Honor `prefers-reduced-motion`.
- Long lists: try `content-visibility: auto` before a virtualization library.

**Safety**
- Destructive actions need confirmation or undo.
- Insert user or imported text with `textContent` or an escaping helper, never raw `innerHTML`.

## Dependencies
Order: web platform, then existing app code, then one approved library, then ask. For a new project, start from J's defaults below.
- Ask before adding any runtime dependency.
- Offline apps: no CDN imports. Bundle or vendor a pinned version, add it to the service worker cache and bump the cache name.
- Check license, last release and the app's minimum browser/OS first.

## J's defaults for new projects
From J's `~/.claude/CLAUDE.md`. If a project already uses a UI library or styling system, stick with it; these apply only to new projects or when nothing is in place, and they win over the tables below for that case.
- Default stack: **shadcn/ui + Tailwind CSS**.
- Primitives: **Radix UI** when building custom components.
- Full component kits, when a complete kit fits better than shadcn: **Mantine**, **Chakra UI** or **MUI**.
- Animation: **Framer Motion** (now published as `motion`).
- Non-React or plain HTML pages: **DaisyUI** (on Tailwind).

## Approved libraries: plain JavaScript / web components
| Need | Use |
| --- | --- |
| Modal, bottom sheet | native `<dialog>` |
| Menu, popover | `popover` attribute (iOS 17+; feature-detect), Floating UI (`@floating-ui/dom`) to position |
| Select, date, one-time code | native inputs (`autocomplete="one-time-code"`) |
| Icons | `lucide` |
| Animation | CSS first, then `motion` (JavaScript API) |
| Animated numbers | `number-flow` |
| Charts | existing SVG/canvas, then `chart.js`; `uplot` for dense time series |
| Reorder by drag | `sortablejs` |
| Very long lists | `@tanstack/virtual-core` |
| Full component kit | Web Awesome (`@awesome.me/webawesome`; free core, paid Pro) |
| Mobile app shell, new apps only | Ionic (`@ionic/core`) |

Do not start new work on Shoelace (sunset; Web Awesome replaces it).

## Approved libraries: React (new projects or existing React apps)
| Need | Use |
| --- | --- |
| Default component system | shadcn/ui on Base UI (`@base-ui/react`) |
| Strict accessibility and internationalization | React Aria Components |
| Batteries-included kit | Mantine; MUI when Material Design is required |
| Toasts / command menu / one-time code | Sonner / cmdk / input-otp |
| Drawer | Base UI Drawer |
| Animation / numbers | `motion` / NumberFlow |
| Charts | Recharts |
| Drag and drop / long lists | dnd kit / Virtuoso |
| Shared state | zustand |
| Class names / variants | clsx / cva |

Pick one component system per app. Do not mix them.

## Native Swift surfaces
Widgets, watch apps and Live Activities use SwiftUI system components and Apple's Human Interface Guidelines.

## Skills (in ui-core `skills/`, synced to each app's `.claude/skills/`)
| When | Skill |
| --- | --- |
| Choosing a library or component | `pick-ui-library` |
| Designing a new screen or redesign | `frontend-design` |
| Phone, PWA or Capacitor behavior | `mobile-native` |
| Review before merge | `web-design-guidelines` |

## Done means
- Checked at phone width (390px) and desktop, in each theme the app supports.
- Keyboard path works; focus is visible.
- Tests pass; service worker cache bumped if shipped files changed.
- Report what still needs checking on a real device.
