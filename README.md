<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="assets/logos/axios-lockup.svg">
    <source media="(prefers-color-scheme: light)" srcset="assets/logos/dark-ink/axios-lockup.svg">
    <img alt="AXIOS" src="assets/logos/axios-lockup.svg" height="104">
  </picture>
</p>

<p align="center">
  <strong>Overengineered on purpose.</strong><br>
  A modular Roblox Luau toolkit separating reusable shared libraries (<code>lib/</code>) from self-contained projects (<code>projects/</code>).
</p>

<p align="center">
  <a href="#quick-launch-limb-extender-ui">Quick Launch</a> &nbsp;·&nbsp;
  <a href="#projects">Projects</a> &nbsp;·&nbsp;
  <a href="#shared-libraries">Shared Libraries</a> &nbsp;·&nbsp;
  <a href="lib/visuals/README.md">Visuals</a> &nbsp;·&nbsp;
  <a href="assets/logos/preview.html">Brand Kit</a>
</p>

<br>

<table align="center">
  <tr>
    <td align="center" width="240">
      <a href="projects/limb-extender/README.md">
        <picture>
          <source media="(prefers-color-scheme: dark)" srcset="assets/logos/limb-extender.svg">
          <source media="(prefers-color-scheme: light)" srcset="assets/logos/dark-ink/limb-extender.svg">
          <img src="assets/logos/limb-extender.svg" width="64" alt="Limb Extender">
        </picture><br>
        <strong>Limb Extender</strong>
      </a><br>
      <sub>Hitbox expansion &amp; per-game adapters</sub>
    </td>
    <td align="center" width="240">
      <a href="lib/visuals/README.md#esp-libvisualsesplua">
        <picture>
          <source media="(prefers-color-scheme: dark)" srcset="assets/logos/esp.svg">
          <source media="(prefers-color-scheme: light)" srcset="assets/logos/dark-ink/esp.svg">
          <img src="assets/logos/esp.svg" width="64" alt="ESP">
        </picture><br>
        <strong>ESP</strong>
      </a><br>
      <sub>Drawing 2D/3D overlays, LOD &amp; occlusion</sub>
    </td>
    <td align="center" width="240">
      <a href="lib/visuals/README.md#chams-libvisualschamslua">
        <picture>
          <source media="(prefers-color-scheme: dark)" srcset="assets/logos/chams.svg">
          <source media="(prefers-color-scheme: light)" srcset="assets/logos/dark-ink/chams.svg">
          <img src="assets/logos/chams.svg" width="64" alt="Chams">
        </picture><br>
        <strong>Chams</strong>
      </a><br>
      <sub>Priority-budgeted Highlight controller</sub>
    </td>
  </tr>
</table>

---

## Repository Layout

```text
.
├── .darklua.json                      # Darklua minifier config (dense + rename_variables)
├── .github/workflows/build.yml        # Auto-builds dist/ loaders & chunks on push to main
├── assets/
│   └── logos/                         # AXIOS brand kit (Syncopate lockup + 4-colorway SVGs)
│       ├── axios.svg                  # Main brand emblem (white + accent, dark surfaces)
│       ├── axios-lockup.svg           # Horizontal wordmark lockup
│       ├── limb-extender.svg          # Limb Extender module emblem
│       ├── esp.svg                    # ESP module emblem
│       ├── chams.svg                  # Chams module emblem
│       ├── banners/                   # Syncopate Bold hero banners (dark surfaces)
│       ├── dark-ink/                  # Dark-shell + accent set & banners (light surfaces)
│       ├── mono-white/                # Colorless white monochrome set
│       ├── mono-dark/                 # Colorless dark monochrome set
│       └── preview.html               # Interactive colorway & PNG/SVG export board
├── dist/                              # Built thin loaders + minified lazy chunks
│   ├── limb-extender.lua              # Thin loader for Limb Extender core API
│   ├── limb-extender-ui.lua           # Thin loader for Limb Extender + Rayfield Gen2 UI
│   └── chunks/                        # Shared maximally minified module chunks
├── scripts/
│   ├── build.ps1                      # Cross-platform chunk & loader build script (Darklua)
│   └── loader-template.lua            # Thin loader source template (FS cache + paced compile)
├── lib/                               # Reusable shared modules
│   ├── README.md                      # Shared library index
│   ├── util.lua                       # Shared Luau helpers (root/focal/clone/stack)
│   ├── http.lua                       # Multi-mode HttpGet/request + compile helper
│   ├── manager/
│   │   ├── init.lua                   # Player/NPC lifecycle, filtering & ConnectionManager
│   │   └── README.md
│   └── visuals/
│       ├── esp.lua                    # Drawing-based 2D/3D ESP with LOD & occlusion
│       ├── chams.lua                  # Priority-budgeted Highlight chams controller
│       └── README.md
└── projects/                          # Standalone tools & script suites
    └── limb-extender/
        ├── core.lua                   # Limb Extender controller source
        ├── ui.lua                     # Rayfield Gen2 UI wrapper ("AXIOS") source
        ├── README.md                  # Full API, schema, UI & internals docs
        └── games/
            ├── brm5.lua               # Blackhawk Rescue Mission 5 remote adapter
            ├── pf.lua                 # Phantom Forces parallel-actor remote adapter
            └── README.md
```

---

## Projects

| Project | Description | Entrypoints | Docs |
|---|---|---|---|
| <picture><source media="(prefers-color-scheme: dark)" srcset="assets/logos/limb-extender.svg"><source media="(prefers-color-scheme: light)" srcset="assets/logos/dark-ink/limb-extender.svg"><img src="assets/logos/limb-extender.svg" width="32" align="absmiddle" alt=""></picture> **Limb Extender** | Hitbox/limb expansion controller with dynamic distance scaling, metatable property/physics spoofing, signal suppression, ESP/Chams orchestration, and per-game adapters. | [`dist/limb-extender.lua`](dist/limb-extender.lua) · [`dist/limb-extender-ui.lua`](dist/limb-extender-ui.lua) | [README](projects/limb-extender/README.md) · [Game Adapters](projects/limb-extender/games/README.md) |

### Quick Launch (Limb Extender UI)

```lua
loadstring(game:HttpGet(
	"https://raw.githubusercontent.com/Axiogenesis/AXIOS/refs/heads/main/dist/limb-extender-ui.lua"
))()
```

### Building Locally

Source files use standard relative `require()` paths and are bundled into `dist/` by [Darklua](https://darklua.com/) (automatically via [`.github/workflows/build.yml`](.github/workflows/build.yml) on push to `main`, or locally with [`scripts/build.ps1`](scripts/build.ps1)):

```powershell
.\scripts\build.ps1
```

---

## Shared Libraries

| Library | Path | Role | Docs |
|---|---|---|---|
| **Util** | [`lib/util.lua`](lib/util.lua) | Shared helpers (`ResolveCharacterRoot`, `ComputeFocalLength`, `CloneDeep`, `IsEmptyList`, `DisconnectList`, `HideStackFn`). | [README](lib/README.md#util-libutillua) |
| **HTTP** | [`lib/http.lua`](lib/http.lua) | Multi-mode `HttpGet` / `request` transport with cached mode detection and `loadstring` compile helpers. | [README](lib/README.md#http-libhttplua) |
| **Manager** | [`lib/manager/init.lua`](lib/manager/init.lua) | Player/NPC discovery, team & whitelist/blacklist filtering, death detection, and `ConnectionManager`. | [README](lib/manager/README.md) |
| <picture><source media="(prefers-color-scheme: dark)" srcset="assets/logos/esp.svg"><source media="(prefers-color-scheme: light)" srcset="assets/logos/dark-ink/esp.svg"><img src="assets/logos/esp.svg" width="32" align="absmiddle" alt=""></picture> **ESP** | [`lib/visuals/esp.lua`](lib/visuals/esp.lua) | Client-side `Drawing` renderer (2D/3D boxes, tracers, skeletons, health bars, labels, offscreen arrows, LOD, occlusion). | [README](lib/visuals/README.md#esp-libvisualsesplua) |
| <picture><source media="(prefers-color-scheme: dark)" srcset="assets/logos/chams.svg"><source media="(prefers-color-scheme: light)" srcset="assets/logos/dark-ink/chams.svg"><img src="assets/logos/chams.svg" width="32" align="absmiddle" alt=""></picture> **Chams** | [`lib/visuals/chams.lua`](lib/visuals/chams.lua) | Multi-source priority `Highlight` manager with 240-highlight pooling and distance-budgeted updates. | [README](lib/visuals/README.md#chams-libvisualschamslua) |

See [`lib/README.md`](lib/README.md) for module details.

---

## License

See [`LICENSE`](LICENSE).
