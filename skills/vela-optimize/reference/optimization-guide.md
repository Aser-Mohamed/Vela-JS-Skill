# Vela JS quick-app optimization guide

Verification key — **[V]** = read directly from the official page on 2026-12-02; **[P]** = from the user's own optimization prompt, not yet confirmed on a page (treat as HYPOTHESIS until checked). API levels are given only where the page states one.

Base URL: https://iot.mi.com/vela/quickapp/zh/

## 1. Memory (guide/best-practice/memory.html) [V]

1. **Non-UI data out of the ViewModel.** Data that is not bound to the UI should not be declared in the ViewModel data (`protected`/`private`); declare constants outside `export default` (`const someObj = {a: 1}`). Reason: fewer observers/data proxies.
2. **Update in place.** `this.list[0].name = 'bb'` instead of `this.list = [{name:'bb', age:21}]` — avoids allocating new memory.
3. **Never cache page properties/methods on global/`$app`.** Page teardown releases page references; a global reference blocks release and can throw later. (Bad: `this.$app.$def.somearray.push(this.foo)` in `onShow`.)
4. **Clear timers in `onDestroy`** (`this.timer = setTimeout(...)` in `onShow`; `if (this.timer) clearTimeout(this.timer)` in `onDestroy`).
5. **Release file/storage reads** after use: `fileData = null; storageData = null;` (results of `file.readText`, `storage.get`).
6. **`global.runGC()`** is available but the page says do not call it often (page jank).
7. **`static` family** — if a bound value never changes:
   - `<text static>{{name}}</text>`, `<image static src="/assets/icon/a.png"/>` (node-level; fewer dynamic nodes, less memory, faster page teardown).
   - `attr.static="{{v}}"` assigns an attribute once.
   - `if`/`for` on a node may only use the `.static` form: `if.static="{{bool}}"`.
   - Node `static` outranks `.static` (no need to add `.static` inside a `static` node).
   - `<block static>`: everything inside is computed and rendered once (enums, immutable lists).
   - Note: the `for` template page does not itself cover `static`; rely on the memory page.
8. **Bundle size**: drop unused deps in `package.json`; prefer lightweight deps; put common methods/constants on `global` (set in `global.js`, `import './global'` in `app.ux`, then `const {foo} = global`). Official QQ Music example: lines 21965 → 13156 (lighter deps) → 6807 (global methods); max memory 4842844 → 3295928 → 1872528 (units as printed on the page).
9. **Images**: scale large images down before compressing (the page names tinypng.com); large images cost memory when loaded.
10. Remove unused CSS and unused JS variables/functions; use as few pages as the requirements allow.

## 2. Business patterns (guide/best-practice/business.html) [V]

- **Lists:** more than 10 items → paginate or load more on reaching the bottom; do not render large data at init.
- **Long text** (agreements, privacy policy): either show a QR code to read on the phone, or render in chunks — keep an array and a `currentKey`; measure content height with `getBoundingClientRect` in `onReady`; when remaining scroll distance < 40, increment `currentKey` and re-measure. (The page's sample omits `this.`; use `this.` when you copy the idea.)
- **Swiper with many images:** don't create one child per image. Use 3 children and swap their data on `@change`; set `loop` true except at the first/last image, where you reset the slots (`[0,1,2]` / `[len-3,len-2,len-1]`) and set `loop` false.
- **Frame rate:** minimise `border-radius` on containers holding images — use pre-rounded images; match image size to its `div`/`image` size (avoid scaling); reduce dynamic style changes; reduce nesting depth; reduce reflow/repaint.
- Wrap risky code in try/catch; show loading when requests are slow; prefer PNG8 when visual quality is not critical (smaller file, better animation/frame rate).

## 3. Common notes and optimizations (guide/other/tips.html) [V]

- Abnormal states to handle: no network, bad/empty data, JS errors, double taps (esp. on request buttons).
- **Screen off → on re-fires `onShow`.** A `fetch` in `onShow` runs again on every wake; guard it.
- `app.ux` code must be inside `<script></script>`.
- `<template>` in a `.ux` file has **one root node**.
- Angle CSS values need units (`total-angle: 360deg`).
- In `list-item`, be careful with `if`/`else`/`show`; keep all items' structure identical.
- `image src`: do not concatenate (`/common/{{type}}`) — bind one whole variable (`src="{{imgPath}}"`); concatenation triggers a compiler warning.
- Fewer/lower-concurrency network requests; cache low-realtime API data locally (mind cache size); limit local file count and don't traverse all files to compute size; low-res network images; **lists paginated, ≤ 20 items per page**; store only the needed fields of responses, not whole payloads; light dependencies; shared code on `global`; loading state to stop repeated taps firing repeated requests.

## 4. Lists (components/container/list.html, list-item.html) [V]

- `list` needs an **explicit height**; only `<list-item>` children; `bounces` (default false); events `scroll`(scrollX, scrollY, scrollState 0/1/2), `scrollbottom`, `scrolltop`, `scrollend`, `scrolltouchup`; methods `scrollTo({index, behavior})`, `scrollBy({left, top, behavior})`.
- `list-item` requires `type`; **same `type` ⇒ identical DOM structure**; set an **explicit width and height** to enable reuse and better performance; `if`/`for` inside can break the identical-structure rule.
- `for` (guide/framework/template/for.html) [V]: use `tid` (a property name, unique, must exist, no expressions) for node reuse; default key is index; `for` only loops arrays; `if` beats `for` on the same tag (avoid combining); custom names can't start with `$` or `_`.

## 5. Animation and transition — see `../vela-ui-design/reference/animation-guide.md` [V]

Optimization angle: animate only what is supported; prefer `opacity` and `transform` in `@keyframes`; avoid animating layout (`width`/`height`) on big subtrees, avoid many simultaneous animations, stop `infinite` animations when the page is hidden. (The last three are performance heuristics = HYPOTHESIS until measured on device.)

## 6. Rules from the source prompt not matched to a page [P]

Treat as HYPOTHESIS until verified on an official page: using `$valid` / `$visible` to skip work for off-screen pages; any "identical DOM" detail beyond what list-item states. Already confirmed above: ~20 items per page, whole-variable `image src`, `onShow` re-run after screen wake, keyframe/transition property limits.

## Checklist (12 audit areas)

1 Startup (app.ux work, imports, init fetches) · 2 ViewModel (non-UI data, in-place updates) · 3 `static` candidates · 4 Template tree (depth, single root) · 5 Lists (type, size, pagination, tid) · 6 Images/media (size, format, src, radius) · 7 Styles (unused, dynamic changes) · 8 Animation (supported props only, cubic-bezier x∈[0,1], 0%/100% keyframes) · 9 Lifecycle/memory (timers, globals, null-out reads, `onShow` re-fire) · 10 Data/network/storage (cache, fields, concurrency) · 11 Package size/build (deps, assets, pages) · 12 Battery (timers, animation loops, polling, wake fetches).

## Official sources
- guide/best-practice/memory.html · guide/best-practice/business.html · guide/other/tips.html
- components/container/list.html · list-item.html · guide/framework/template/for.html
- components/general/animation-style.html · tools/debug/multi-screens.html (simulator ≠ device)
