# Working animations on Vela JS — verified rules

Source: components/general/animation-style.html (read 2026-12-02). Only API level stated on the page: `1070+` for multiple `animation-name`s.

## Keyframe animations (`@keyframes` + `animation-*`)
Properties allowed **inside `@keyframes`** (nothing else):
| Property | Notes |
|---|---|
| `background-color` | `<color>` |
| `background-position` | length/percent/keywords, 1–4 values, default `0px 0px` |
| `opacity` | number |
| `width` / `height` | `<length>` only — **no percentages** |
| `transform` | rotate, scale, translate |

**You must write the `0%` (or `from`) and `100%` (or `to`) keyframes explicitly.**

Animation properties: `animation-name` (must match an `@keyframes`; multiple names, comma-separated, API 1070+, start together), `animation-duration` and `animation-delay` (`s`/`ms`, default 0), `animation-iteration-count` (integer or `infinite`, default 1), `animation-timing-function` (`linear`, `ease` default, `ease-in`, `ease-out`, `ease-in-out`, `cubic-bezier(x1,y1,x2,y2)` with **x1,x2 ∈ [0,1]**, `step-start`, `step-end`, `steps(n[, jump-start|jump-end|jump-none|jump-both|start|end])`), `transform`, `transform-origin` (only meaningful together with `transform`; px or %).

`transform` functions (2D only): `translate`, `translateX`, `translateY` (length or %), `scale`, `scaleX`, `scaleY` (number), `rotate` (deg).

```css
@keyframes pulse { from { opacity: 1; transform: scale(1); } to { opacity: 0.4; transform: scale(1.15); } }
.dot { animation-name: pulse; animation-duration: 800ms; animation-iteration-count: infinite; animation-timing-function: ease-in-out; }
```

## Transitions (state change through a class)
`transition-property` (default `all`), `transition-duration` (default 0s), `transition-timing-function` (default ease), `transition-delay` (default 0s); shorthand `transition: width 2000ms ease-in 500ms`.

**Supported properties:** `width`, `height`, `opacity`, `visibility`, `border-width`, `border-color`, `background-color`, `background-position`.

**Not supported (do not use in `transition-property`):** `color`, `transform`, `transform-origin`, `padding*`, `margin*`, `border` shorthands and per-side width/color, `border-radius` (all corners), `background` shorthand, `background-size`, `flex`, `flex-grow/shrink/basis`, `left/top/right/bottom`.

Trigger pattern (official): bind a class (`class="div {{otherClass}}"`) and change it from script; the transition runs between the old and new values.

## Design guidance
- Need to move something? Use a **keyframe animation with `transform: translate…`** — not a transition on `left/top/margin` (unsupported).
- Need to change the colour of text? `color` can't be transitioned or keyframed here; fade two overlaid texts with `opacity`, or animate `background-color`.
- Prefer `opacity` + `transform` (cheap, supported in keyframes). Use `width/height` animations on small elements only.
- Keep durations short on wearables (HYPOTHESIS: 150–400 ms for UI feedback), stop `infinite` loops when not visible (clear class/timer in `onHide`/`onDestroy`) to save battery.
- Test on a real device: the simulator does not represent real performance.

## Validation checklist
☐ every keyframe property is in the allowed table ☐ 0%/100% present ☐ cubic-bezier x ∈ [0,1] ☐ no unsupported transition property ☐ units on angles/time ☐ multiple `animation-name` only if the target platform supports API 1070+.
