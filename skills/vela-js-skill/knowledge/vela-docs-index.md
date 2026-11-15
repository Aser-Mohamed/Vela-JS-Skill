# Vela official docs index (knowledge base)

> Complete link index of the official **Xiaomi Vela JS APP** documentation: https://iot.mi.com/vela/quickapp/en/
> **143 pages** on the official site, compiled from the site's navigation sidebars, plus external resources in section 6. See *Provenance* at the end for what has and has not been re-verified.

## How the AI MUST use this index (mandatory)

1. **Never rely on memory for Vela APIs.** Before you write or review code that uses any component attribute/style/event, `@system.*` method, manifest field, lifecycle hook or build option you have not already confirmed in this skill's bundled files, find its page here and **fetch it** (WebFetch / browser / `curl`) and read the relevant tables.
2. **Source-of-truth order:** (a) `rules/` hard constraints (whitelists, formatting) → (b) the official page listed here → (c) bundled `knowledge/` + `prompts/` → (d) your own memory (never sufficient on its own).
3. **Whitelist conflicts:** if the docs describe something that `rules/vela-platform.md` forbids or does not list (rows marked **N**, anything not in the component whitelist), follow the whitelist, tell the user, and ask before using it.
4. **If a page cannot be fetched** (offline, blocked, 404), say so explicitly, fall back to the bundled knowledge, and mark the item `⚠ unverified` in the tech design / final summary. Do not guess.
5. **Traceability:** the S2 technical design must list the doc URLs it relied on (section "参考文档"), and S3 must re-check any API/property not listed there before using it.
6. **Language mirror:** every URL has a Simplified-Chinese twin — replace `/quickapp/en/` with `/quickapp/zh/`. The Chinese pages are sometimes more complete; try them when an English page is thin.

## Lookup recipes

| I need to know … | Open |
|---|---|
| Which attributes/styles/events a component supports | `components/<group>/<name>.html` (+ General Style / Common Attributes / Common Events) |
| How to declare an API / which `features` to put in manifest.json | Project Configuration (`guide/framework/manifest.html`) + the API page |
| Page data, lifecycle, `public/protected/private` | Script pages under `guide/framework/script/` |
| Routing / passing params | `features/basic/router.html` + `guide/framework/page-switch.html` |
| Screen shape/size adaptation | `guide/multi-screens/` + `guide/design/multi-screens.html` |
| Memory / startup performance | `guide/best-practice/` |
| Build / package / release | `tools/toolkit/`, `tools/release/`, `guide/publish/` |
| A feature added in a newer API level | `guide/version/APILevel*.html` |

Whitelist column: **Y** = allowed by `rules/vela-platform.md`; **N** = documented on the site but not whitelisted (ask the user first). Blank = not applicable (guide/hub page).


## 0. Site hubs

Top-level entry points of the docs site.

| Page | URL | Covers |
|---|---|---|
| [Home](https://iot.mi.com/vela/quickapp/en/) | `https://iot.mi.com/vela/quickapp/en/` | Landing page of the Xiaomi Vela JS APP docs. |
| [Tutorials (overview)](https://iot.mi.com/vela/quickapp/en/guide/) | `https://iot.mi.com/vela/quickapp/en/guide/` | Application features, scenarios, technical advantages, front-end paradigm, dev process (setup, develop, debug, package, publish). |
| [Components (index)](https://iot.mi.com/vela/quickapp/en/components/) | `https://iot.mi.com/vela/quickapp/en/components/` | Component reference index: general specs, container, basic, form components. |
| [JS API (index)](https://iot.mi.com/vela/quickapp/en/features/) | `https://iot.mi.com/vela/quickapp/en/features/` | Interface overview: basic function, data file, system capability, media interfaces. |
| [Samples](https://iot.mi.com/vela/quickapp/en/samples/) | `https://iot.mi.com/vela/quickapp/en/samples/` | Sample apps with GitHub/Gitee sources (see section 6). |
| [Tools (AIoT-IDE)](https://iot.mi.com/vela/quickapp/en/tools/) | `https://iot.mi.com/vela/quickapp/en/tools/` | About AIoT-IDE: the official IDE for Vela quick apps. |

## 1. Tutorials / Guide

Framework syntax, project layout, configuration, optimisation and release rules. Read these before inventing any project structure, manifest field or lifecycle usage.

| Page | URL | Covers |
|---|---|---|
| [Quick Start](https://iot.mi.com/vela/quickapp/en/guide/start.html) | `https://iot.mi.com/vela/quickapp/en/guide/start.html` | Quick-start hub. |
| [Environment Setup](https://iot.mi.com/vela/quickapp/en/guide/start/use-ide.html) | `https://iot.mi.com/vela/quickapp/en/guide/start/use-ide.html` | Install and use AIoT-IDE; create, run/debug and package projects. |
| [Project Overview](https://iot.mi.com/vela/quickapp/en/guide/start/project-overview.html) | `https://iot.mi.com/vela/quickapp/en/guide/start/project-overview.html` | Layout of a newly created project. |
| [Write Page UI](https://iot.mi.com/vela/quickapp/en/guide/start/user-interface.html) | `https://iot.mi.com/vela/quickapp/en/guide/start/user-interface.html` | Building a page UI with template and style. |
| [Adding Interaction](https://iot.mi.com/vela/quickapp/en/guide/start/add-interactivity.html) | `https://iot.mi.com/vela/quickapp/en/guide/start/add-interactivity.html` | Event handling and state changes on a page. |
| [Data Acquisition](https://iot.mi.com/vela/quickapp/en/guide/start/data-fetch.html) | `https://iot.mi.com/vela/quickapp/en/guide/start/data-fetch.html` | Fetching data and rendering it. |
| [Build Parameters](https://iot.mi.com/vela/quickapp/en/guide/start/toolkit-params.html) | `https://iot.mi.com/vela/quickapp/en/guide/start/toolkit-params.html` | aiot-toolkit build parameters. |
| [Basic Features](https://iot.mi.com/vela/quickapp/en/guide/framework/) | `https://iot.mi.com/vela/quickapp/en/guide/framework/` | Framework basics hub. |
| [Project Structure](https://iot.mi.com/vela/quickapp/en/guide/framework/project-structure.html) | `https://iot.mi.com/vela/quickapp/en/guide/framework/project-structure.html` | Directory structure of a quick-app project. |
| [Project Configuration (manifest.json)](https://iot.mi.com/vela/quickapp/en/guide/framework/manifest.html) | `https://iot.mi.com/vela/quickapp/en/guide/framework/manifest.html` | manifest.json: app config, router/pages, features (API declarations), device/screen settings. |
| [UX File](https://iot.mi.com/vela/quickapp/en/guide/framework/ux.html) | `https://iot.mi.com/vela/quickapp/en/guide/framework/ux.html` | app.ux and page .ux files: template, style and script sections. |
| [Template Syntax](https://iot.mi.com/vela/quickapp/en/guide/framework/template/) | `https://iot.mi.com/vela/quickapp/en/guide/framework/template/` | Data binding, event binding, list rendering, conditional rendering, logic blocks. |
| [Template: Props](https://iot.mi.com/vela/quickapp/en/guide/framework/template/Props.html) | `https://iot.mi.com/vela/quickapp/en/guide/framework/template/Props.html` | Passing props to components. |
| [Template: Event Binding](https://iot.mi.com/vela/quickapp/en/guide/framework/template/event.html) | `https://iot.mi.com/vela/quickapp/en/guide/framework/template/event.html` | Binding events in templates. |
| [Template: Loop Directives](https://iot.mi.com/vela/quickapp/en/guide/framework/template/for.html) | `https://iot.mi.com/vela/quickapp/en/guide/framework/template/for.html` | List rendering directives. |
| [Template: Conditional Directives](https://iot.mi.com/vela/quickapp/en/guide/framework/template/if.html) | `https://iot.mi.com/vela/quickapp/en/guide/framework/template/if.html` | Conditional rendering directives. |
| [Template: Computed Properties](https://iot.mi.com/vela/quickapp/en/guide/framework/template/computed.html) | `https://iot.mi.com/vela/quickapp/en/guide/framework/template/computed.html` | Computed properties. |
| [Template: Components](https://iot.mi.com/vela/quickapp/en/guide/framework/template/component.html) | `https://iot.mi.com/vela/quickapp/en/guide/framework/template/component.html` | Custom components: import, props, events. |
| [Style Syntax](https://iot.mi.com/vela/quickapp/en/guide/framework/style/) | `https://iot.mi.com/vela/quickapp/en/guide/framework/style/` | Selectors, selector priority, style precompilation (less/sass). |
| [Script Syntax](https://iot.mi.com/vela/quickapp/en/guide/framework/script/) | `https://iot.mi.com/vela/quickapp/en/guide/framework/script/` | Script section hub. |
| [Script: Global Attributes and Methods](https://iot.mi.com/vela/quickapp/en/guide/framework/script/global-data-method.html) | `https://iot.mi.com/vela/quickapp/en/guide/framework/script/global-data-method.html` | Global objects and methods. |
| [Script: Page Data Object](https://iot.mi.com/vela/quickapp/en/guide/framework/script/page-data.html) | `https://iot.mi.com/vela/quickapp/en/guide/framework/script/page-data.html` | Page data objects (public / protected / private / data). |
| [Script: Lifecycle](https://iot.mi.com/vela/quickapp/en/guide/framework/script/lifecycle.html) | `https://iot.mi.com/vela/quickapp/en/guide/framework/script/lifecycle.html` | Page and app lifecycle callbacks (onInit, onReady, onShow, onHide, onDestroy ...). |
| [Page Switching](https://iot.mi.com/vela/quickapp/en/guide/framework/page-switch.html) | `https://iot.mi.com/vela/quickapp/en/guide/framework/page-switch.html` | Navigating between pages with the router, passing params. |
| [Advanced Features](https://iot.mi.com/vela/quickapp/en/guide/framework/other/) | `https://iot.mi.com/vela/quickapp/en/guide/framework/other/` | Framework expansion capabilities hub. |
| [Multilingual Support (i18n)](https://iot.mi.com/vela/quickapp/en/guide/framework/other/i18n.html) | `https://iot.mi.com/vela/quickapp/en/guide/framework/other/i18n.html` | Localisation of app text. |
| [Background Running](https://iot.mi.com/vela/quickapp/en/guide/framework/other/background-running.html) | `https://iot.mi.com/vela/quickapp/en/guide/framework/other/background-running.html` | Running app logic in the background. |
| [hap link](https://iot.mi.com/vela/quickapp/en/guide/framework/other/hap-schema.html) | `https://iot.mi.com/vela/quickapp/en/guide/framework/other/hap-schema.html` | hap:// links to open apps/pages. |
| [Page Launch Mode](https://iot.mi.com/vela/quickapp/en/guide/framework/other/launch-mode.html) | `https://iot.mi.com/vela/quickapp/en/guide/framework/other/launch-mode.html` | Page launch modes. |
| [Multi-screen Adaptation](https://iot.mi.com/vela/quickapp/en/guide/multi-screens/) | `https://iot.mi.com/vela/quickapp/en/guide/multi-screens/` | Adapting one app to multiple screen sizes/shapes. |
| [Multi-screen: Adaptation Specifications](https://iot.mi.com/vela/quickapp/en/guide/multi-screens/specs.html) | `https://iot.mi.com/vela/quickapp/en/guide/multi-screens/specs.html` | Specs for multi-screen adaptation. |
| [Multi-screen: Code Examples](https://iot.mi.com/vela/quickapp/en/guide/multi-screens/samples.html) | `https://iot.mi.com/vela/quickapp/en/guide/multi-screens/samples.html` | Adaptation code examples. |
| [Multi-screen: Conditional Compilation](https://iot.mi.com/vela/quickapp/en/guide/multi-screens/conditional-compilation.html) | `https://iot.mi.com/vela/quickapp/en/guide/multi-screens/conditional-compilation.html` | Conditional compilation for different devices/screens. |
| [Dynamic Component](https://iot.mi.com/vela/quickapp/en/guide/framework/other/dynamic-component.html) | `https://iot.mi.com/vela/quickapp/en/guide/framework/other/dynamic-component.html` | Dynamic components. |
| [Developer Materials](https://iot.mi.com/vela/quickapp/en/guide/developer-materials/) | `https://iot.mi.com/vela/quickapp/en/guide/developer-materials/` | Developer materials hub. |
| [Extension Components](https://iot.mi.com/vela/quickapp/en/guide/developer-materials/extension-components.html) | `https://iot.mi.com/vela/quickapp/en/guide/developer-materials/extension-components.html` | Extension components. |
| [Design Guidelines](https://iot.mi.com/vela/quickapp/en/guide/design/) | `https://iot.mi.com/vela/quickapp/en/guide/design/` | Design guidelines hub. |
| [Multi-screen Design](https://iot.mi.com/vela/quickapp/en/guide/design/multi-screens.html) | `https://iot.mi.com/vela/quickapp/en/guide/design/multi-screens.html` | Design specifications for multiple screens. |
| [Best Practices](https://iot.mi.com/vela/quickapp/en/guide/best-practice/) | `https://iot.mi.com/vela/quickapp/en/guide/best-practice/` | Best-practices hub. |
| [Memory Optimization](https://iot.mi.com/vela/quickapp/en/guide/best-practice/memory.html) | `https://iot.mi.com/vela/quickapp/en/guide/best-practice/memory.html` | Reducing memory use (critical on wearables). |
| [Common Business Optimization](https://iot.mi.com/vela/quickapp/en/guide/best-practice/business.html) | `https://iot.mi.com/vela/quickapp/en/guide/best-practice/business.html` | Common business-logic optimisations. |
| [Startup Latency Optimization](https://iot.mi.com/vela/quickapp/en/guide/best-practice/start.html) | `https://iot.mi.com/vela/quickapp/en/guide/best-practice/start.html` | Reducing app and page startup latency. |
| [Release](https://iot.mi.com/vela/quickapp/en/guide/publish/) | `https://iot.mi.com/vela/quickapp/en/guide/publish/` | Release process hub. |
| [Acceptance Criteria](https://iot.mi.com/vela/quickapp/en/guide/publish/acceptance-criteria.html) | `https://iot.mi.com/vela/quickapp/en/guide/publish/acceptance-criteria.html` | Criteria an app must meet to be released. |
| [Version Notes](https://iot.mi.com/vela/quickapp/en/guide/version/) | `https://iot.mi.com/vela/quickapp/en/guide/version/` | API level history hub. |
| [API Level 2](https://iot.mi.com/vela/quickapp/en/guide/version/APILevel2.html) | `https://iot.mi.com/vela/quickapp/en/guide/version/APILevel2.html` | Changes in API level 2. |
| [API Level 3](https://iot.mi.com/vela/quickapp/en/guide/version/APILevel3.html) | `https://iot.mi.com/vela/quickapp/en/guide/version/APILevel3.html` | Changes in API level 3. |
| [API Level 4](https://iot.mi.com/vela/quickapp/en/guide/version/APILevel4.html) | `https://iot.mi.com/vela/quickapp/en/guide/version/APILevel4.html` | Changes in API level 4. |
| [FAQ](https://iot.mi.com/vela/quickapp/en/guide/other/faq.html) | `https://iot.mi.com/vela/quickapp/en/guide/other/faq.html` | Frequently asked questions. |
| [Precautions](https://iot.mi.com/vela/quickapp/en/guide/other/tips.html) | `https://iot.mi.com/vela/quickapp/en/guide/other/tips.html` | Things to watch out for. |

## 2. Components

Per-component reference: attributes, styles, events, methods, examples. Whitelist column: Y = allowed by `rules/vela-platform.md`.

| Page | URL | Covers | Whitelist |
|---|---|---|---|
| [General Component Description](https://iot.mi.com/vela/quickapp/en/components/general/) | `https://iot.mi.com/vela/quickapp/en/components/general/` | Shared specs hub. |  |
| [General Style](https://iot.mi.com/vela/quickapp/en/components/general/style.html) | `https://iot.mi.com/vela/quickapp/en/components/general/style.html` | Style properties common to components. |  |
| [Color Configuration](https://iot.mi.com/vela/quickapp/en/components/general/color.html) | `https://iot.mi.com/vela/quickapp/en/components/general/color.html` | Supported colour formats/values. |  |
| [Animation Styles](https://iot.mi.com/vela/quickapp/en/components/general/animation-style.html) | `https://iot.mi.com/vela/quickapp/en/components/general/animation-style.html` | Animation style properties. |  |
| [Background Image Style](https://iot.mi.com/vela/quickapp/en/components/general/background-img-styles.html) | `https://iot.mi.com/vela/quickapp/en/components/general/background-img-styles.html` | Background image styling. |  |
| [Common Attributes](https://iot.mi.com/vela/quickapp/en/components/general/properties.html) | `https://iot.mi.com/vela/quickapp/en/components/general/properties.html` | Attributes shared by all components. |  |
| [Common Events](https://iot.mi.com/vela/quickapp/en/components/general/events.html) | `https://iot.mi.com/vela/quickapp/en/components/general/events.html` | Events shared by all components. |  |
| [Common Methods](https://iot.mi.com/vela/quickapp/en/components/general/methods.html) | `https://iot.mi.com/vela/quickapp/en/components/general/methods.html` | Methods shared by all components. |  |
| [Container Components](https://iot.mi.com/vela/quickapp/en/components/container/) | `https://iot.mi.com/vela/quickapp/en/components/container/` | Container components hub. |  |
| [div](https://iot.mi.com/vela/quickapp/en/components/container/div.html) | `https://iot.mi.com/vela/quickapp/en/components/container/div.html` | Basic container component. | Y |
| [list](https://iot.mi.com/vela/quickapp/en/components/container/list.html) | `https://iot.mi.com/vela/quickapp/en/components/container/list.html` | List container component. | Y |
| [list-item](https://iot.mi.com/vela/quickapp/en/components/container/list-item.html) | `https://iot.mi.com/vela/quickapp/en/components/container/list-item.html` | List item component (child of list). | Y |
| [scroll](https://iot.mi.com/vela/quickapp/en/components/container/scroll.html) | `https://iot.mi.com/vela/quickapp/en/components/container/scroll.html` | Scroll container. | Y |
| [stack](https://iot.mi.com/vela/quickapp/en/components/container/stack.html) | `https://iot.mi.com/vela/quickapp/en/components/container/stack.html` | Stack container component. | Y |
| [swiper](https://iot.mi.com/vela/quickapp/en/components/container/swiper.html) | `https://iot.mi.com/vela/quickapp/en/components/container/swiper.html` | Swiper container component. | Y |
| [Basic Components](https://iot.mi.com/vela/quickapp/en/components/basic/) | `https://iot.mi.com/vela/quickapp/en/components/basic/` | Basic components hub. |  |
| [text](https://iot.mi.com/vela/quickapp/en/components/basic/text.html) | `https://iot.mi.com/vela/quickapp/en/components/basic/text.html` | Text display (incl. multi-line overflow). | Y |
| [span](https://iot.mi.com/vela/quickapp/en/components/basic/span.html) | `https://iot.mi.com/vela/quickapp/en/components/basic/span.html` | Span component. | Y |
| [a](https://iot.mi.com/vela/quickapp/en/components/basic/a.html) | `https://iot.mi.com/vela/quickapp/en/components/basic/a.html` | Hyperlink component. | Y |
| [image](https://iot.mi.com/vela/quickapp/en/components/basic/image.html) | `https://iot.mi.com/vela/quickapp/en/components/basic/image.html` | Image display. | Y |
| [image-animator](https://iot.mi.com/vela/quickapp/en/components/basic/image-animator.html) | `https://iot.mi.com/vela/quickapp/en/components/basic/image-animator.html` | Image-animator component. | Y |
| [progress](https://iot.mi.com/vela/quickapp/en/components/basic/progress.html) | `https://iot.mi.com/vela/quickapp/en/components/basic/progress.html` | Progress component. | Y |
| [marquee](https://iot.mi.com/vela/quickapp/en/components/basic/marquee.html) | `https://iot.mi.com/vela/quickapp/en/components/basic/marquee.html` | Scrolling text. | Y |
| [chart](https://iot.mi.com/vela/quickapp/en/components/basic/chart.html) | `https://iot.mi.com/vela/quickapp/en/components/basic/chart.html` | Charts. | Y |
| [qrcode](https://iot.mi.com/vela/quickapp/en/components/basic/qrcode.html) | `https://iot.mi.com/vela/quickapp/en/components/basic/qrcode.html` | QR code rendering. | Y |
| [barcode](https://iot.mi.com/vela/quickapp/en/components/basic/barcode.html) | `https://iot.mi.com/vela/quickapp/en/components/basic/barcode.html` | Barcode rendering. | Y |
| [Form Components](https://iot.mi.com/vela/quickapp/en/components/form/) | `https://iot.mi.com/vela/quickapp/en/components/form/` | Form components hub. |  |
| [input](https://iot.mi.com/vela/quickapp/en/components/form/input.html) | `https://iot.mi.com/vela/quickapp/en/components/form/input.html` | Input component. | Y |
| [picker](https://iot.mi.com/vela/quickapp/en/components/form/picker.html) | `https://iot.mi.com/vela/quickapp/en/components/form/picker.html` | Picker component. | Y |
| [switch](https://iot.mi.com/vela/quickapp/en/components/form/switch.html) | `https://iot.mi.com/vela/quickapp/en/components/form/switch.html` | Switch component. | Y |
| [slider](https://iot.mi.com/vela/quickapp/en/components/form/slider.html) | `https://iot.mi.com/vela/quickapp/en/components/form/slider.html` | Slider. | Y |

## 3. JS API (features)

System modules (`@system.xxx`). Y = in the API whitelist of `rules/vela-platform.md`. **N = documented on the site but NOT whitelisted — do not use unless the user explicitly approves.**

| Page | URL | Covers | Whitelist |
|---|---|---|---|
| [General Specifications](https://iot.mi.com/vela/quickapp/en/features/grammar.html) | `https://iot.mi.com/vela/quickapp/en/features/grammar.html` | How to import and call system interfaces. |  |
| [Basic Features](https://iot.mi.com/vela/quickapp/en/features/basic/) | `https://iot.mi.com/vela/quickapp/en/features/basic/` | Basic function interfaces hub. |  |
| [app — Application Context](https://iot.mi.com/vela/quickapp/en/features/basic/app.html) | `https://iot.mi.com/vela/quickapp/en/features/basic/app.html` | `app` module: application context/info. | Y |
| [device — Device Information](https://iot.mi.com/vela/quickapp/en/features/basic/device.html) | `https://iot.mi.com/vela/quickapp/en/features/basic/device.html` | `device` module: device/screen info. | Y |
| [router — Page Routing](https://iot.mi.com/vela/quickapp/en/features/basic/router.html) | `https://iot.mi.com/vela/quickapp/en/features/basic/router.html` | `router` module: page navigation. | Y |
| [configuration — Application Configuration](https://iot.mi.com/vela/quickapp/en/features/basic/configuration.html) | `https://iot.mi.com/vela/quickapp/en/features/basic/configuration.html` | `configuration` module: application configuration. | Y |
| [Network Access](https://iot.mi.com/vela/quickapp/en/features/network/) | `https://iot.mi.com/vela/quickapp/en/features/network/` | Network interfaces hub. |  |
| [fetch — Data Request](https://iot.mi.com/vela/quickapp/en/features/network/fetch.html) | `https://iot.mi.com/vela/quickapp/en/features/network/fetch.html` | `fetch` module: HTTP requests. | Y |
| [interconnect — Device Communication](https://iot.mi.com/vela/quickapp/en/features/network/interconnect.html) | `https://iot.mi.com/vela/quickapp/en/features/network/interconnect.html` | `interconnect` module: phone/device interconnect. | Y |
| [request — Download](https://iot.mi.com/vela/quickapp/en/features/network/request.html) | `https://iot.mi.com/vela/quickapp/en/features/network/request.html` | Download requests. | **N** |
| [uploadtask](https://iot.mi.com/vela/quickapp/en/features/network/uploadtask.html) | `https://iot.mi.com/vela/quickapp/en/features/network/uploadtask.html` | Upload tasks. | **N** |
| [Data Files](https://iot.mi.com/vela/quickapp/en/features/data/) | `https://iot.mi.com/vela/quickapp/en/features/data/` | Data/file interfaces hub. |  |
| [storage — Data Storage](https://iot.mi.com/vela/quickapp/en/features/data/storage.html) | `https://iot.mi.com/vela/quickapp/en/features/data/storage.html` | `storage` module: key-value storage. | Y |
| [file — File Storage](https://iot.mi.com/vela/quickapp/en/features/data/file.html) | `https://iot.mi.com/vela/quickapp/en/features/data/file.html` | `file` module: file operations (move, info, delete ...). | Y |
| [System Capabilities](https://iot.mi.com/vela/quickapp/en/features/system/) | `https://iot.mi.com/vela/quickapp/en/features/system/` | System capability interfaces hub. |  |
| [network — Network Information](https://iot.mi.com/vela/quickapp/en/features/system/network.html) | `https://iot.mi.com/vela/quickapp/en/features/system/network.html` | `network` module: connectivity info. | Y |
| [vibrator — Vibration](https://iot.mi.com/vela/quickapp/en/features/system/vibrator.html) | `https://iot.mi.com/vela/quickapp/en/features/system/vibrator.html` | `vibrator` module. | Y |
| [brightness — Screen Brightness](https://iot.mi.com/vela/quickapp/en/features/system/brightness.html) | `https://iot.mi.com/vela/quickapp/en/features/system/brightness.html` | `brightness` module. | Y |
| [record — Audio Recording](https://iot.mi.com/vela/quickapp/en/features/system/record.html) | `https://iot.mi.com/vela/quickapp/en/features/system/record.html` | `record` module. | Y |
| [geolocation](https://iot.mi.com/vela/quickapp/en/features/system/geolocation.html) | `https://iot.mi.com/vela/quickapp/en/features/system/geolocation.html` | `geolocation` module. | Y |
| [sensor](https://iot.mi.com/vela/quickapp/en/features/system/sensor.html) | `https://iot.mi.com/vela/quickapp/en/features/system/sensor.html` | `sensor` module. | Y |
| [event](https://iot.mi.com/vela/quickapp/en/features/system/event.html) | `https://iot.mi.com/vela/quickapp/en/features/system/event.html` | System events. | **N** |
| [battery — Power Information](https://iot.mi.com/vela/quickapp/en/features/system/battery.html) | `https://iot.mi.com/vela/quickapp/en/features/system/battery.html` | `battery` module. | Y |
| [volume — System Volume](https://iot.mi.com/vela/quickapp/en/features/system/volume.html) | `https://iot.mi.com/vela/quickapp/en/features/system/volume.html` | `volume` module. | Y |
| [zip — Unzip](https://iot.mi.com/vela/quickapp/en/features/system/zip.html) | `https://iot.mi.com/vela/quickapp/en/features/system/zip.html` | Decompression. | **N** |
| [bluetooth](https://iot.mi.com/vela/quickapp/en/features/system/bluetooth.html) | `https://iot.mi.com/vela/quickapp/en/features/system/bluetooth.html` | Bluetooth. | **N** |
| [Security](https://iot.mi.com/vela/quickapp/en/features/security/) | `https://iot.mi.com/vela/quickapp/en/features/security/` | Security interfaces hub. |  |
| [crypto — Cryptographic Algorithm](https://iot.mi.com/vela/quickapp/en/features/security/crypto.html) | `https://iot.mi.com/vela/quickapp/en/features/security/crypto.html` | `crypto` module. | Y |
| [Others](https://iot.mi.com/vela/quickapp/en/features/other/) | `https://iot.mi.com/vela/quickapp/en/features/other/` | Other interfaces hub. |  |
| [audio](https://iot.mi.com/vela/quickapp/en/features/other/audio.html) | `https://iot.mi.com/vela/quickapp/en/features/other/audio.html` | `audio` module: audio playback and events. | Y |
| [prompt — Popup](https://iot.mi.com/vela/quickapp/en/features/other/prompt.html) | `https://iot.mi.com/vela/quickapp/en/features/other/prompt.html` | `prompt` module: toast/dialog popups. | Y |

## 4. Tools (AIoT-IDE / aiot-toolkit)

IDE, emulator, debugging, build and release tooling.

| Page | URL | Covers |
|---|---|---|
| [Understanding the Interface](https://iot.mi.com/vela/quickapp/en/tools/start/project.html) | `https://iot.mi.com/vela/quickapp/en/tools/start/project.html` | IDE interface tour. |
| [Create a New Project](https://iot.mi.com/vela/quickapp/en/tools/project/creat-project.html) | `https://iot.mi.com/vela/quickapp/en/tools/project/creat-project.html` | Creating a project in the IDE. |
| [Project Type](https://iot.mi.com/vela/quickapp/en/tools/project/template.html) | `https://iot.mi.com/vela/quickapp/en/tools/project/template.html` | Project types/templates. |
| [Managing Projects](https://iot.mi.com/vela/quickapp/en/tools/project/project.html) | `https://iot.mi.com/vela/quickapp/en/tools/project/project.html` | Managing existing projects. |
| [Device Management](https://iot.mi.com/vela/quickapp/en/tools/emulator/create-emulator.html) | `https://iot.mi.com/vela/quickapp/en/tools/emulator/create-emulator.html` | Creating and managing emulator devices. |
| [Run the Emulator](https://iot.mi.com/vela/quickapp/en/tools/emulator/emulator-run.html) | `https://iot.mi.com/vela/quickapp/en/tools/emulator/emulator-run.html` | Running the emulator. |
| [Code Completion](https://iot.mi.com/vela/quickapp/en/tools/dev/start.html) | `https://iot.mi.com/vela/quickapp/en/tools/dev/start.html` | Code completion. |
| [Code Beautification](https://iot.mi.com/vela/quickapp/en/tools/dev/format.html) | `https://iot.mi.com/vela/quickapp/en/tools/dev/format.html` | Formatting. |
| [Application Hot Update](https://iot.mi.com/vela/quickapp/en/tools/dev/build.html) | `https://iot.mi.com/vela/quickapp/en/tools/dev/build.html` | Hot update during development. |
| [Visual Editing](https://iot.mi.com/vela/quickapp/en/tools/dev/manifest.html) | `https://iot.mi.com/vela/quickapp/en/tools/dev/manifest.html` | Visual editing of manifest. |
| [AI Automated Workflow Generation](https://iot.mi.com/vela/quickapp/en/tools/dev/official-site-tutorial.html) | `https://iot.mi.com/vela/quickapp/en/tools/dev/official-site-tutorial.html` | Official AI workflow toolkit (`npx create-vela-workflow`), Vela knowledge base, Figma MCP, `velajs-mcp` debugging service. |
| [Compile Preview](https://iot.mi.com/vela/quickapp/en/tools/debug/start.html) | `https://iot.mi.com/vela/quickapp/en/tools/debug/start.html` | Compile and preview. |
| [Log Viewing](https://iot.mi.com/vela/quickapp/en/tools/debug/watch-log.html) | `https://iot.mi.com/vela/quickapp/en/tools/debug/watch-log.html` | Viewing logs. |
| [Debug and Run](https://iot.mi.com/vela/quickapp/en/tools/debug/debug.html) | `https://iot.mi.com/vela/quickapp/en/tools/debug/debug.html` | Debugging. |
| [Function Buttons](https://iot.mi.com/vela/quickapp/en/tools/debug/toolbar.html) | `https://iot.mi.com/vela/quickapp/en/tools/debug/toolbar.html` | Toolbar buttons. |
| [Build Settings](https://iot.mi.com/vela/quickapp/en/tools/debug/build-setting.html) | `https://iot.mi.com/vela/quickapp/en/tools/debug/build-setting.html` | Build settings. |
| [Memory Analysis](https://iot.mi.com/vela/quickapp/en/tools/debug/memory.html) | `https://iot.mi.com/vela/quickapp/en/tools/debug/memory.html` | Memory analysis. |
| [Multi-Screen Adaptation (simulator)](https://iot.mi.com/vela/quickapp/en/tools/debug/multi-screens.html) | `https://iot.mi.com/vela/quickapp/en/tools/debug/multi-screens.html` | Multi-screen UI simulator. |
| [Optimization Scoring](https://iot.mi.com/vela/quickapp/en/tools/debug/audit.html) | `https://iot.mi.com/vela/quickapp/en/tools/debug/audit.html` | Optimisation scoring/audit. |
| [Real Device Debugging](https://iot.mi.com/vela/quickapp/en/tools/devicedebug/start.html) | `https://iot.mi.com/vela/quickapp/en/tools/devicedebug/start.html` | Real device debugging. |
| [AIoT-toolkit](https://iot.mi.com/vela/quickapp/en/tools/toolkit/start.html) | `https://iot.mi.com/vela/quickapp/en/tools/toolkit/start.html` | Command-line compilation toolkit. |
| [Upgrade Migration](https://iot.mi.com/vela/quickapp/en/tools/toolkit/update.html) | `https://iot.mi.com/vela/quickapp/en/tools/toolkit/update.html` | Migrating/upgrading toolkit versions. |
| [Packaging Applications](https://iot.mi.com/vela/quickapp/en/tools/release/start.html) | `https://iot.mi.com/vela/quickapp/en/tools/release/start.html` | Packaging an app (RPK). |
| [Release Application](https://iot.mi.com/vela/quickapp/en/tools/release/release.html) | `https://iot.mi.com/vela/quickapp/en/tools/release/release.html` | Releasing an app. |
| [AIoT IDE (download)](https://iot.mi.com/vela/quickapp/en/tools/aiot-ide.html) | `https://iot.mi.com/vela/quickapp/en/tools/aiot-ide.html` | AIoT-IDE page linked from the AI workflow tutorial. |

Note: `messagecenter` is in the API whitelist but has **no page** in the English docs navigation. Treat it as `⚠ unverified` and check the Chinese docs / the user's existing code before use.

## 5. Chinese mirror

Same structure under `https://iot.mi.com/vela/quickapp/zh/` (home: https://iot.mi.com/vela/quickapp/zh/guide/).

## 6. External resources

| Resource | URL | Notes |
|---|---|---|
| open-vela quick-app runtime | https://github.com/open-vela/frameworks_runtimes_quickapp | Quick application runtime for openvela (source). |
| open-vela docs: quick app | https://gitcode.com/open-vela/docs/blob/dev/en/api/framework/quickapp/index.md | Markdown docs mirrored from the open-vela project. |
| open-vela docs: quick app basics | https://gitcode.com/open-vela/docs/blob/dev/en/api/framework/quickapp/basic.md | Basic interfaces. |
| open-vela docs: framework index | https://gitcode.com/open-vela/docs/blob/dev/en/api/framework/index.md | Framework API index. |
| Official sample apps (GitHub) | https://github.com/open-vela/packages_apps/tree/dev/wearable | Wearable samples root; Gitee mirror: https://gitee.com/open-vela/packages_apps/tree/dev/wearable |
| Sample: Calendar | https://github.com/open-vela/packages_apps/tree/dev/wearable/calendar | |
| Sample: Chart | https://github.com/open-vela/packages_apps/tree/dev/wearable/chart | |
| Sample: Calculator UI (multi-screen) | https://github.com/open-vela/packages_apps/tree/dev/wearable/multi-screen-calculator | |
| Sample: To-Do List (multi-screen) | https://github.com/open-vela/packages_apps/tree/dev/wearable/multi_screen_todolist | |
| Sample: Player | https://github.com/open-vela/packages_apps/tree/dev/wearable/player | |
| Sample: Settings UI | https://github.com/open-vela/packages_apps/tree/dev/wearable/settings | |
| Sample: Publish-Subscribe (eventBus) | https://github.com/open-vela/packages_apps/tree/dev/wearable/eventBus | |
| Sample: Parent-Child component communication | https://github.com/open-vela/packages_apps/tree/dev/wearable/parentChildComp | |
| Sample: Cross-device image transfer | https://github.com/open-vela/packages_apps/tree/dev/wearable/interconnect_image_demo | |
| Sample: Input method | https://github.com/NEORUAA/Vela_input_method | Community keyboard component. |
| velajs-mcp (npm) | https://www.npmjs.com/package/velajs-mcp | MCP service for debugging Vela JS apps (referenced by the official AI workflow tutorial). |
| Official AI workflow tutorial | https://iot.mi.com/vela/quickapp/en/tools/dev/official-site-tutorial.html | `npx create-vela-workflow`, `npx create-aiot ux`, Copilot/Kiro modes. |

## Provenance

- Compiled on 2026-10-26 from the English site's navigation (home, guide, components, features, samples and tools sidebars and body links).
- Re-checked on 2026-11-15: 16 pages were fetched again and loaded with the expected titles (`guide/other/faq.html` and 15 under `tools/`). The other pages could not be re-fetched that day because the fetch tool refused the domain, so they are **unverified, not known to be broken**.
- Xiaomi may rename or add pages. If a URL returns 404, open the section hub in section 0 (or the `/zh/` mirror), find the current page, and use that. Add new pages to the right table when you find them.
- Run `bash tests/check-docs-links.sh` from the repo root on a machine with normal internet access to check every URL in this file.
