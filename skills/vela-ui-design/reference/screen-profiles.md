# Screen profiles (Xiaomi Vela devices)

Source: guide/design/multi-screens.html and guide/framework/style/media-query.html, read 2026-12-02. Newer devices appear over time — read `device.getInfo()` at runtime and re-check the page rather than hard-coding.

| Device | Type | Shape | Size | Resolution | PPI | DPR | Width in dp (as listed) |
|---|---|---|---|---|---|---|---|
| Xiaomi Watch S1 Pro | watch | circle | 1.47" | 480×480 | 326 | 2.0 | 240 |
| Xiaomi Watch H1 / S3 / S4 sport / **S4** | watch | circle | 1.43" | 466×466 | 326 | 2.0 | 233 |
| Xiaomi Watch S5 | watch | circle | 1.485" | 480×480 | 323 | 2.0 | 240 |
| **REDMI Watch 5** | watch | rect | 2.07" | 432×514 | 324 | 2.0 | 216 |
| Xiaomi Band 8 Pro / 9 Pro | band | rect | 1.74" | 336×480 | 336 | 2.1 | 168 (listed) |
| Xiaomi Band 9 | band | pill-shaped (capsule) | 1.62" | 192×490 | 325 | 2.0 | 96 |
| Xiaomi Band 10 | band | pill-shaped (capsule) | 1.725" | 212×520 | 326 | 2.0 | 106 |

Note: 336 ÷ 2.1 = 160, but the page lists 168 dp for the 336×480 bands. The page is inconsistent here; do not rely on that figure — read the real value from `device`.

## Shape families (official reference data)
| Shape | Aspect W/H range | Recommended ratio | Recommended design resolution |
|---|---|---|---|
| circle | = 1 | 1 | 466×466 |
| rect | 0.5 ≤ W/H < 1 | 0.7 | 336×480 |
| pill-shaped (capsule) | 0.3 < W/H < 0.5 | 0.39 | 192×490 |

Computed (not from the page): S4 1:1; REDMI Watch 5 432/514 ≈ 0.84 (the "big, nearly square" rect — fits the rect family, ratio nearer 1 than Band Pro's 0.7); Band 9 ≈ 0.39; Band 10 ≈ 0.41; Band 8/9 Pro 0.7.

## Device support caveats (media-query page)
Media-query features: not supported on S1 Pro, Mi Band 8 Pro, Redmi Watch 4 and the wrist ECG/BP recorder; Band 9/9 Pro and Watch S3 support level-2 features only; Band 10, Watch S4, REDMI Watch 5/6 and Watch S5 are supported. So **do not depend on `@media` for Band 8 Pro-class devices**; give them a base style that works alone, or branch in JS with `device.getInfo()`.

## Safe area
Circle and pill screens clip content at curved edges. Official guidance: put core function in the safe area; make list text/content fully visible and tappable at the edges. No numeric values are published. Heuristic (HYPOTHESIS, tune on device): circle — keep primary content within a centred inscribed square (~70% of the width) and let only backgrounds bleed; pill — keep ≥ 8–10% side padding and push top/bottom items inward by the corner radius.

## Simulator presets (tools/debug/multi-screens.html)
xiaomiWatch (466×466), redmiWatch, xiaomiBand, xiaomiBandpro, xiaomi10Band, xiaomiSoundMini; custom size must be >100 and <800, shape circle or rect (rounded corners allowed), type watch/band/smartspeaker. Only the vela-watch-4.0 image has all presets; simulator ≠ real device performance.
