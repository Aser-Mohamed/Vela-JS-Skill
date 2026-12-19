# Layout patterns and element construction

Everything uses only documented building blocks: flex containers, `%`, `px`/`dp`, `list`/`list-item`, `swiper`, `progress`, `image`, `text`, `div`. Check each component's page in the docs index before using attributes not shown here.

## Page skeleton (single root)
```html
<template>
  <div class="page">
    <div class="header">…</div>
    <div class="body">…</div>
  </div>
</template>
<style>
  .page   { width: 100%; height: 100%; flex-direction: column; }
  .header { flex-shrink: 0; }
  .body   { flex-grow: 1; }
</style>
```

## Per-shape variants via media queries (verified syntax)
```css
.container { flex-direction: column; align-items: center; padding-top: 40px; }
@media screen and (shape: circle) {
  .container { padding-left: 80px; padding-right: 80px; flex-direction: row; justify-content: space-between; }
}
@media screen and (shape: pill-shaped) {
  .container { padding-top: 50px; }
}
```
(Base style works alone, for devices that don't support media queries.)

## Safe-area helper (px values scale with designWidth; tune on device)
Use a wrapper class per shape that sets padding; keep scrollable lists full-bleed but give the first/last `list-item` extra margin so they can scroll clear of the curve.

## Lists
`<list style="height:…">` with `<list-item type="row" style="width:100%;height:Npx">`; identical structure per type; paginate (≤20/page, load more on `scrollbottom`); give distinct `type` for header/footer/"load more" rows. Use `tid`.

## Element recipes
- **Primary metric:** large `text` centred, unit in smaller `text` beside it (row), `static` if immutable.
- **Ring/arc progress:** `progress type="arc"` on circle; `horizontal` on rect/pill (official example).
- **Action row (capsule):** stack full-width buttons vertically, ≥ comfortable touch height (use dp so physical size holds; the docs give no minimum touch size — HYPOTHESIS: ~40dp).
- **Card grids (rect/large rect):** 2 columns via `flex-wrap: wrap` and `width: 48%`; on capsule fall back to 1 column via `@media (shape: pill-shaped)`.
- **Pre-rounded images** instead of `border-radius` on image containers (frame-rate guidance).
- **Image sizing:** match asset pixel size to the element's rendered size; don't scale in layout.

## Keep it cheap (see vela-optimize)
Shallow tree, few dynamic style changes, `static` for fixed bindings, one image `src` variable per node, no `if`/`show` that changes DOM inside same-type list items.
