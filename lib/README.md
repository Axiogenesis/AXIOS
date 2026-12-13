<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="../assets/logos/banners/shared-libs-banner.svg">
    <source media="(prefers-color-scheme: light)" srcset="../assets/logos/dark-ink/banners/shared-libs-banner.svg">
    <img alt="SHARED LIBS" src="../assets/logos/banners/shared-libs-banner.svg" height="76">
  </picture>
</p>

<p align="center">
  <a href="../README.md">← AXIOS</a> &nbsp;·&nbsp;
  <a href="manager/README.md">Manager</a> &nbsp;·&nbsp;
  <a href="visuals/README.md">Visuals</a> &nbsp;·&nbsp;
  <a href="../projects/limb-extender/README.md">Limb Extender</a>
</p>

---

Reusable Roblox Luau modules bundled into projects via Darklua (`require()`).

## Modules

| Module | File | Role | Documentation |
|---|---|---|---|
| **Util** | [`util.lua`](util.lua) | Shared helper utilities (`ResolveCharacterRoot`, `ComputeFocalLength`, `CloneDeep`, `IsEmptyList`, `DisconnectList`, `HideStackFn`). | [Below](#util-libutillua) |
| **HTTP** | [`http.lua`](http.lua) | Multi-mode HTTP transport (`game:HttpGet`, cached `HttpGet`, `request` / `http_request` / `http.request`) + `loadstring` compile helpers. | [Below](#http-libhttplua) |
| **Manager** | [`manager/init.lua`](manager/init.lua) | Target lifecycle, player/NPC discovery, team/filter evaluation, and `ConnectionManager`. | [`manager/README.md`](manager/README.md) |
| <picture><source media="(prefers-color-scheme: dark)" srcset="../assets/logos/esp.svg"><source media="(prefers-color-scheme: light)" srcset="../assets/logos/dark-ink/esp.svg"><img src="../assets/logos/esp.svg" width="32" align="absmiddle" alt=""></picture> **ESP** | [`visuals/esp.lua`](visuals/esp.lua) | `Drawing`-based 2D/3D ESP renderer with LOD tiers, occlusion, and custom resolvers. | [`visuals/README.md`](visuals/README.md#esp-libvisualsesplua) |
| <picture><source media="(prefers-color-scheme: dark)" srcset="../assets/logos/chams.svg"><source media="(prefers-color-scheme: light)" srcset="../assets/logos/dark-ink/chams.svg"><img src="../assets/logos/chams.svg" width="32" align="absmiddle" alt=""></picture> **Chams** | [`visuals/chams.lua`](visuals/chams.lua) | Multi-source priority `Highlight` manager with 240-highlight pooling and distance budgeting. | [`visuals/README.md`](visuals/README.md#chams-libvisualschamslua) |

---

## Util (`lib/util.lua`)

Required directly by `manager`, `esp`, `chams`, and `projects/limb-extender/core.lua` (which also mirrors it onto `getgenv().limbExtenderData.util` for external consumers):

| Export | Purpose |
|---|---|
| `HideStackFn(fn) -> function` | Wraps `setstackhidden(fn, true)` when supported by the executor. |
| `CloneDeep(src, seen?) -> table` | Cycle-safe deep table clone. |
| `IsEmptyList(t) -> boolean` | Returns `true` for `nil` or empty tables. |
| `DisconnectList(conns)` | Safely disconnects an array of `RBXScriptConnection`s. |
| `ResolveCharacterRoot(char, allowFallbackSearch?) -> BasePart?` | Resolves `PrimaryPart`, then `HumanoidRootPart` / `Root` / `UpperTorso` / `Torso` / `Head`, with optional recursive `BasePart` fallback. |
| `ComputeFocalLength(vpX, vpY, fov, fovMode) -> number` | Computes camera focal length accounting for `FieldOfViewMode` (`Diagonal`, `MaxAxis`, vertical). |

---

## HTTP (`lib/http.lua`)

Shared remote fetch/compile layer used for external dependencies (Rayfield Gen2) and remote game adapters (`projects/limb-extender/games/*.lua`):

| Export | Returns | Purpose |
|---|---|---|
| `Http.Get(url)` | `string?` | Probes and caches the working transport (`game:HttpGet` → cached `game.HttpGet` → `request` / `http_request` / `http.request`). |
| `Http.Compile(source)` | `function?` | Compiles a Luau source string via `pcall(loadstring, source)`. |
| `Http.FetchFn(url)` | `function?` | Fetches `url` and returns the compiled chunk function. |
| `Http.LoadURL(url, requireResult?, ...)` | `boolean, any` | Fetches, compiles, and invokes a remote chunk with optional varargs. |
