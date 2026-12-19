# Multi-screen strategy

Source: guide/multi-screens/specs.html, guide/design/multi-screens.html, media-query.html (read 2026-12-02).

## Units
- `px` is **not physical**: it scales against `manifest.json` → `config.designWidth`. With `designWidth: 336`, `width:168px` is 168 on a 336-wide screen and 96 on a 192-wide one. Design in draft pixels; the system scales.
- `%` relative to the parent. Containers are flex by default → use `flex-grow`, `justify-content`, `align-items` for fluid layout.
- `dp` (API level 3+): physical-size-like. dp = resolution ÷ DPR; DPR = PPI ÷ 160. Use `dp` to keep roughly equal physical size so larger screens show more (e.g. wrapping tiles `width:116dp; height:30dp; font-size:15dp`).
- Rule of thumb: **px for proportional art, dp for touch targets/text that must stay physically comparable**, % for fill.

## Decide the design count
| Targets | Plan |
|---|---|
| One shape | One design |
| Circle + rect (+ capsule) | Three designs, or two: (circle+rect shared) + (capsule) when one design truly works on both |
| Large rect (REDMI Watch) | Use the rect design; add room (more columns/rows, larger type), don't just scale |

## Mechanisms (all verified on the pages)
1. `@media screen and (shape: circle) { … }` / `(shape: pill-shaped)` / `(shape: rect)`. Also `(device-type: watch|band|smartspeaker)`, width/height (dp), `aspect-ratio` (`x / y`). Level-4 range syntax and `or`/`not`/`only`/comma need API level 3+.
2. `@import './x.css' screen and (shape: circle);` (API 3+) to split styles per shape.
3. JS: `import device from '@system.device'; device.getInfo({success: ret => ret.screenShape})` returns shape and resolution (official example switches `<progress type>` between `arc` for circle and `horizontal` otherwise).
4. Conditional compilation: see guide/multi-screens/conditional-compilation.html in the docs index.

## Per-shape playbook (design guidance; heuristics where marked)
- **Circle (S4 466×466, S1 Pro/S5 480×480):** centre-weighted; hero value in the middle, secondary info top/bottom; arcs (`progress type="arc"`) suit it; lists need top/bottom padding so first/last item is not clipped. Official example moves header items to a row with 80px side padding at designWidth 466.
- **Capsule (Band 9 192×490, Band 10 212×520):** very narrow and tall — single column, large vertical rhythm, big touch rows, short labels, vertical lists/swipers; official example uses `flex-direction: column; align-items: center; padding-top: 50px` for pill.
- **Rect band (Band 8/9 Pro 336×480):** the "default" rectangle; two-line cards or 2-column grids are feasible; fewer edge-clipping concerns than circle/pill.
- **Large rect (REDMI Watch 5 432×514, 216 dp wide):** more width and height than bands: use 2-column grids, side-by-side value+chart, larger type, persistent secondary info instead of hiding it in sub-pages; keep thumb-reachable controls at the bottom; do not stretch band layouts.
- Heuristic (HYPOTHESIS): treat any W/H between 0.5 and 1 as rect, below 0.5 as capsule, ≈1 and `shape: circle` as round.

## Verification checklist
Run each preset in the simulator; check first/last list item visibility on circle and pill; check text wrapping at 192-wide; check `@media` fallbacks on devices without media-query support; record anything not checked on a real device.
