# Final checklist — run before saying a Vela app is done

Use this after writing or changing a project. Fix what you can; report what you could not check.

## manifest.json (`src/manifest.json`)
Required: `package` (com.company.module), `name`, `icon` (`/common/logo.png`), `versionCode` (integer), `minPlatformVersion`, `config` (`logLevel`, `designWidth`), `router` (`entry` + `pages`). Recommended: `versionName`, `deviceTypeList` (e.g. `["watch"]`), `features`.
Reference: https://iot.mi.com/vela/quickapp/zh/guide/framework/manifest.html

## Consistency
- Every page in `router.pages` exists under `src/pages/`.
- Every image referenced in a `.ux` file exists (usually `src/common/images/`).
- Every `import … from '@system.xxx'` is declared in `features`.
- Components and APIs used are on the platform whitelist (`rules/vela-platform.md`) or verified in the docs index.
- `package.json` has no forbidden third-party libraries.

## Assets
- `src/common/logo.png` exists and is a real PNG.
- Every PNG under `src/common/images/` is a real, displayable image.
- No `<icon_font>` / `<icon-font>` components — use `<image>` with a PNG.
- No emoji characters in UI text — use `<image>` with a PNG.

## Page basics
- One `<template>` root; `app.ux` code is inside `<script>`; angle values have units (`360deg`).
- Timers cleared in `onDestroy`; network/storage calls wrapped in error handling.

## Quick shell checks (run in the project root)
```bash
file src/common/logo.png                       # should say "PNG image"
grep -rn '<icon_font\|<icon-font' src/         # should print nothing
ls src/pages                                   # compare with router.pages in manifest.json
```
