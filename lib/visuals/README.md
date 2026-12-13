<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="../../assets/logos/banners/visuals-banner.svg">
    <source media="(prefers-color-scheme: light)" srcset="../../assets/logos/dark-ink/banners/visuals-banner.svg">
    <img alt="VISUALS" src="../../assets/logos/banners/visuals-banner.svg" height="76">
  </picture>
</p>

<p align="center">
  <a href="../../README.md">← AXIOS</a> &nbsp;·&nbsp;
  <a href="../README.md">Shared Libraries</a> &nbsp;·&nbsp;
  <a href="#esp-libvisualsesplua">ESP</a> &nbsp;·&nbsp;
  <a href="#chams-libvisualschamslua">Chams</a>
</p>

---

Client-side visual overlay modules:
- [`esp.lua`](#esp-libvisualsesplua) — `Drawing`-based 2D/3D ESP renderer with LOD tiers, occlusion checks, offscreen arrows, and custom resolvers.
- [`chams.lua`](#chams-libvisualschamslua) — Multi-source priority `Highlight` chams controller with 240-highlight pooling and distance-budgeted updates.

> **Prerequisite:** Both modules read shared helpers from `getgenv().limbExtenderData.util` (`ResolveCharacterRoot`, `ComputeFocalLength`). See [`lib/README.md`](../README.md).

---

## <picture><source media="(prefers-color-scheme: dark)" srcset="../../assets/logos/esp.svg"><source media="(prefers-color-scheme: light)" srcset="../../assets/logos/dark-ink/esp.svg"><img src="../../assets/logos/esp.svg" width="44" align="absmiddle" alt=""></picture> ESP (`lib/visuals/esp.lua`)

A client-side `Drawing` API renderer for character models with pooled draw objects, per-distance LOD tiers, throttled raycast occlusion, offscreen indicator arrows, and pluggable game resolvers.

### Loading

```lua
local ESP = loadstring(game:HttpGet(
	"https://raw.githubusercontent.com/Axiogenesis/AXIOS/refs/heads/main/lib/visuals/esp.lua"
))()

local esp = ESP.new({
	Enabled = true,
	Color   = Color3.fromRGB(255, 50, 50),
})

esp:Track(targetModel)
esp:Start()
```

### API Reference

| Method | Returns | Description |
|---|---|---|
| `ESP.new(config?)` | `ESP` | Constructs a new ESP controller with optional config overrides. |
| `esp:Start()` | `nil` | Binds the render loop (`RunService.RenderStepped`). |
| `esp:Stop()` | `nil` | Stops the render loop and hides all active `Drawing` objects. |
| `esp:Destroy()` | `nil` | Stops rendering, releases pooled `Drawing` objects, and clears state. |
| `esp:Track(model, rootOrHint?, humHint?)` | `boolean, string?` | Adds a character model to tracking with optional root/humanoid hints. |
| `esp:Untrack(model)` | `nil` | Removes a model from tracking and clears its cached metadata. |
| `esp:ClearCharacters()` | `nil` | Untracks all models and hides active draws. |
| `esp:SetOptions(options)` | `nil` | Merges a partial configuration table into the active config. |
| `esp:Set(key, value)` | `nil` | Fast-path update for a single configuration key without full config rebuild. |
| `esp:SetLocalCharacter(model)` / `esp:GetLocalCharacter()` | `nil` / `Model?` | Sets or gets the local character used for `FilterLocalCharacter` and occlusion ignore lists. |
| `esp:GetMeta(model)` | `table?` | Returns cached per-model metadata (root, humanoid, skeleton bones, occlusion state, label cache). |
| `esp:RenderStep(dt)` | `nil` | Executes a single render pass (invoked automatically while started). |

### Configuration Options

| Key | Type | Default | Description |
|---|---|---|---|
| `Enabled` | `boolean` | `true` | Master draw switch. |
| `Color` | `Color3` | `RGB(255, 50, 50)` | 2D box, tracer, and offscreen arrow color. |
| `Box3DColor` | `Color3` | `RGB(255, 50, 50)` | 3D oriented bounding box color. |
| `HealthColor` | `Color3` | `RGB(9, 255, 0)` | Full-health bar color. |
| `EmptyColor` | `Color3` | `RGB(255, 0, 0)` | Empty-health bar color. |
| `SkeletonColor` | `Color3` | `RGB(255, 157, 0)` | Skeleton line color. |
| `TextColor` | `Color3` | `RGB(255, 255, 255)` | Label text color. |
| `TextSize` | `number` | `16` | Label font size. |
| `ShowDistance` | `boolean` | `false` | Appends distance in studs to labels. |
| `UseOffscreenPoint` | `boolean` | `true` | Draws radial offscreen arrows for targets behind or outside the viewport. |
| `OffscreenMaxDistance` | `number` | `500` | Maximum distance for offscreen indicator arrows. |
| `FilterLocalCharacter` | `boolean` | `true` | Skips rendering on the local player's character. |
| `AutoUntrackMissing` | `boolean` | `true` | Automatically untracks models whose `Parent` becomes `nil`. |
| `TracerOrigin` | `Vector2 \| function \| string?` | `nil` | Custom tracer origin (defaults to bottom-center of viewport). |
| `LOD` | `table` | See below | Distance thresholds and occlusion settings. |
| `Flags` | `table` | See below | Per-tier feature flags (`Near`, `Medium`, `Far`). |
| `SkeletonMaps` | `table` | `R15` / `R6` | Bone pair lists for skeleton rendering. |
| `CanDraw` | `function(model) -> boolean` | `nil` | Optional draw-gate predicate. |
| `TextResolver` | `function(model, meta) -> string` | `model.Name` | Custom label text resolver. |
| `HealthResolver` | `function(model) -> (hp, maxHp)` | `nil` | Custom health resolver for games without standard `Humanoid.Health`. |
| `SkeletonResolver` | `function(model) -> table?` | `nil` | Custom bone-pair resolver for non-standard rigs. |
| `BBoxResolver` | `function(model) -> (cframe, size)` | `nil` | Custom bounding-box resolver. |
| `RootResolver` | `function(model) -> BasePart?` | `nil` | Custom root part resolver. |
| `LimbBoundsResolver` | `function(model) -> (part, size)` | `nil` | Custom expanded-limb bounds override. |

#### Default `LOD` & `Flags`

```lua
LOD = {
	MaxDistance        = 500,
	NearDistance       = 100,
	MediumDistance     = 250,
	OcclusionEnabled   = true,
	OcclusionFrequency = 4,
}

Flags = {
	Near   = { Box = true, Tracer = true, Skeleton = true,  Health = true,  Label = true,  Box3D = false },
	Medium = { Box = true, Tracer = true, Skeleton = false, Health = true,  Label = true,  Box3D = false },
	Far    = { Box = true, Tracer = true, Skeleton = false, Health = false, Label = false, Box3D = false },
}
```

---

## <picture><source media="(prefers-color-scheme: dark)" srcset="../../assets/logos/chams.svg"><source media="(prefers-color-scheme: light)" srcset="../../assets/logos/dark-ink/chams.svg"><img src="../../assets/logos/chams.svg" width="44" align="absmiddle" alt=""></picture> Chams (`lib/visuals/chams.lua`)

A multi-source `Highlight` manager (`v2.5.0`) that enforces Roblox's active highlight ceiling via distance-prioritized budgeting (`MAX_ACTIVE_HIGHLIGHTS = 240`) and instance pooling (`MAX_POOL_SIZE = 64`), with optional external Heartbeat ticking.

### Loading

```lua
local Chams = loadstring(game:HttpGet(
	"https://raw.githubusercontent.com/Axiogenesis/AXIOS/refs/heads/main/lib/visuals/chams.lua"
))()

Chams.AddHighlight(targetModel, "MySource", {
	FillColor           = Color3.fromRGB(255, 255, 0),
	OutlineColor        = Color3.new(1, 1, 1),
	FillTransparency    = 0.5,
	OutlineTransparency = 0.5,
	DepthMode           = Enum.HighlightDepthMode.AlwaysOnTop,
}, 1)
```

### Key Features

- **Multi-source priority:** Multiple systems can attach highlights to the same character under distinct `sourceKey` strings with numeric `priority`; the highest-priority source wins and falls back cleanly when removed.
- **Distance-budgeted pool:** When more than `240` targets want highlights simultaneously, `StepBudget` selects the nearest/on-screen targets relative to the origin provider (`0.15s` poll cadence) and recycles `Highlight` instances through an internal pool (`64` max cached).
- **Shadow property caching:** Tracks last-applied properties per `Highlight` to avoid redundant property writes.
- **External ticker support:** Can run standalone or hand its budget step to a parent scheduler via `SetExternalTicker`.

### API Reference

| Function | Returns | Description |
|---|---|---|
| `Chams.AddHighlight(character, sourceKey, properties?, priority?, skipWatch?, rootHint?)` | `nil` | Registers or updates a highlight layer for `character` under `sourceKey`. |
| `Chams.UpdateHighlight(character, sourceKey, properties)` | `boolean` | Updates properties for an existing `(character, sourceKey)` entry; returns `false` if not present. |
| `Chams.RemoveHighlight(character, sourceKey)` | `nil` | Removes `sourceKey`'s layer from `character` (falling back to the next highest-priority source if any). |
| `Chams.RemoveAllHighlights(character)` | `nil` | Strips all highlight sources from `character`. |
| `Chams.IsHighlighted(character, sourceKey?)` | `boolean` | Returns `true` if `character` has an active highlight (optionally filtered by `sourceKey`). |
| `Chams.UpdateSource(sourceKey, properties)` | `nil` | Batch-updates highlight properties across every character registered under `sourceKey`. |
| `Chams.RemoveSource(sourceKey)` | `nil` | Removes `sourceKey` from all characters and releases unused highlights. |
| `Chams.ClearAllHighlights()` | `nil` | Clears all active highlights across all sources. |
| `Chams.SetOriginProvider(fn)` | `nil` | Sets `function() -> Vector3?` used to compute target distances during budget selection. |
| `Chams.SetExternalTicker(enabled, wakeFn?)` | `nil` | Delegates budget ticking to an external Heartbeat loop. |
| `Chams.NeedsBudgetStep()` | `boolean` | Returns `true` when active demand exceeds budget or needs re-evaluation. |
| `Chams.StepBudget(originPos?, force?)` | `nil` | Runs one distance-budget selection pass. |
| `Chams.Destroy()` | `nil` | Clears all highlights, destroys pooled instances, and tears down the container. |
