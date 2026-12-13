<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="../../assets/logos/banners/manager-banner.svg">
    <source media="(prefers-color-scheme: light)" srcset="../../assets/logos/dark-ink/banners/manager-banner.svg">
    <img alt="MANAGER" src="../../assets/logos/banners/manager-banner.svg" height="76">
  </picture>
</p>

<p align="center">
  <a href="../../README.md">← AXIOS</a> &nbsp;·&nbsp;
  <a href="../README.md">Shared Libraries</a> &nbsp;·&nbsp;
  <a href="../visuals/README.md">Visuals</a>
</p>

---

A target lifecycle, player/NPC discovery, team/filter evaluation, and connection management module for Roblox Luau.

## Loading

```lua
local ManagerModule = loadstring(game:HttpGet(
	"https://raw.githubusercontent.com/Axiogenesis/AXIOS/refs/heads/main/lib/manager/init.lua"
))()

local Manager           = ManagerModule.Manager
local ConnectionManager = ManagerModule.ConnectionManager
```

> **Prerequisite:** Requires `getgenv().limbExtenderData.util` (`ResolveCharacterRoot`, `IsEmptyList`). See [`lib/README.md`](../README.md).

---

## Module Exports

| Export | Type | Description |
|---|---|---|
| `Manager` | `table` (callable via `__call`) | Target lifecycle & filter manager (`Manager.new(config)` or `Manager(config)`). |
| `ConnectionManager` | `table` | Labeled `RBXScriptConnection` tracker with batch cleanup. |
| `NormalizeDirectoryPath(path)` | `function(string) -> string` | Normalizes a dot/slash workspace directory path string. |
| `ResolveCharacterRoot(char, allowFallback?)` | `function(Model, boolean?) -> BasePart?` | Resolves a character's root `BasePart`. |
| `IsLiveInstance(inst)` | `function(any) -> boolean` | Returns `true` if `inst` is an `Instance` currently parented inside `game`. |

---

## `ConnectionManager` API

Lightweight wrapper for tracking and disconnecting `RBXScriptConnection`s by optional string label.

| Method | Description |
|---|---|
| `ConnectionManager.new()` | Creates a new connection manager. |
| `cm:Track(conn, label?)` | Registers an existing connection. If `label` already exists, disconnects the previous connection first. |
| `cm:Connect(signal, fn, label?)` | Connects `fn` to `signal` and tracks the resulting connection. |
| `cm:Disconnect(label)` | Disconnects and removes a single labeled connection. |
| `cm:DisconnectAll()` | Disconnects all tracked connections (labeled and unlabeled). |
| `cm:Destroy()` | Disconnects all connections and clears internal state. |

---

## `Manager` Configuration

Pass a config table to `Manager.new(userSettings)` or update keys live via `manager:Set(key, value)`.

### Target & Limb Settings

| Key | Type | Default | Description |
|---|---|---|---|
| `TARGET_LIMB` | `string` | `"Head"` | Target `BasePart` name or slash/dot path segment to watch on tracked models. |
| `PLAYER_ENABLED` | `boolean` | `true` | Tracks player characters. |
| `NPC_ENABLED` | `boolean` | `false` | Scans and tracks NPC models in `NPC_DIRECTORIES` (or `Workspace` fallback). |
| `FORCEFIELD_CHECK` | `boolean` | `false` | Skips targets that currently have a `ForceField`. |
| `STOP_TRACKING_ON_DEATH` | `boolean` | `true` | Untracks targets when they die and fires `ON_TARGET_REVIVED` if they recover. |
| `DEATH_DETECT_METHOD` | `string` | `"Health"` | Death strategy (`"Health"`, `"State"`, or `"Custom"`). |
| `CUSTOM_HEALTH_CHECK` | `function?` | `nil` | Custom alive predicate `function(model) -> boolean`. |
| `CUSTOM_DEATH_EVENTS` | `boolean` | `false` | Disables automatic death polling in favor of manual `:SetTargetDead(model, isDead)` calls. |

### NPC Discovery

| Key | Type | Default | Description |
|---|---|---|---|
| `NPC_DETECTION_MODE` | `string` | `"Humanoid"` | `"Humanoid"` (requires `Humanoid`), `"Smart"` (heuristic rig anatomy + `AnimationController` + health markers), or `"All"` (any model with `TARGET_LIMB`). |
| `NPC_SPAWN_WAIT_TIMEOUT` | `number` | `5` | Seconds to wait for a newly spawned NPC's required parts before giving up (capped at `128` concurrent watches). |
| `NPC_FILTER` | `function?` | `nil` | Optional predicate `function(model) -> boolean` to accept/reject NPC candidates. |
| `NPC_DIRECTORIES` | `table` | `{}` | Array of `Instance` containers or path strings to watch for NPCs. Falls back to `Workspace` when empty. |

### Teams, Whitelists & Custom Characters

| Key | Type | Default | Description |
|---|---|---|---|
| `TEAM_MODE` | `string` | `"none"` | Team filter mode (`"none"`, `"enemies"`, `"allies"`, etc.). |
| `CUSTOM_TEAM_RESOLVER` | `function?` | `nil` | Custom resolver `function(player) -> any` for games without standard `Player.Team`. |
| `TEAM_WHITELIST` | `table?` | `nil` | Team allowlist. |
| `TEAM_BLACKLIST` | `table?` | `nil` | Team denylist. |
| `PLAYER_WHITELIST` | `table?` | `nil` | Player allowlist. |
| `PLAYER_BLACKLIST` | `table?` | `nil` | Player denylist. |
| `CUSTOM_CHARACTER_SYSTEM` | `boolean` | `false` | Disables default `Player.Character` tracking; use `:RegisterPlayerCharacter` / `:UnregisterPlayerCharacter`. |
| `GET_PLAYER_FROM_CHARACTER` | `function?` | `nil` | Custom resolver `function(model) -> Player?`. |

### Lifecycle Callbacks

| Key | Signature | When Fired |
|---|---|---|
| `ON_CHARACTER_ADDED` | `function(player, model)` | Eligible player character starts being tracked. |
| `ON_CHARACTER_REMOVING` | `function(player, model)` | Player character stops being tracked. |
| `ON_NPC_ADDED` | `function(model)` | Eligible NPC starts being tracked. |
| `ON_NPC_REMOVING` | `function(model)` | NPC stops being tracked. |
| `ON_LIMB_READY` | `function(model, limb)` | Target limb `BasePart` is found on a live tracked model. |
| `ON_LIMB_LOST` | `function(model, limb)` | Target limb is removed, target dies, or target is untracked. |
| `ON_TARGET_REVIVED` | `function(model)` | Previously dead target becomes alive again. |

---

## `Manager` Instance Methods

### Lifecycle & Config
- `manager:Start()` — Begins tracking players and/or NPCs and binds signals.
- `manager:Stop()` — Stops tracking, disconnects active target watches, and clears tracked sets.
- `manager:IsRunning() -> boolean` — Returns `true` if running and not destroyed.
- `manager:Set(key, value)` / `manager:Get(key) -> any` — Updates or reads configuration keys live (recompiles filters or rescans targets as needed).
- `manager:Destroy()` — Stops tracking, disconnects local/internal connections, and destroys `ReferenceCharacterChanged`.

### Directories & Filtering
- `manager:AddDirectory(dir)` / `manager:RemoveDirectory(dir)` — Adds or removes an `Instance` or path string NPC directory.
- `manager:GetDirectories() -> { any }` — Returns active NPC directories.
- `manager:ReevaluateNPC(model)` — Re-runs eligibility checks for a single NPC model.
- `manager:ReevaluatePlayerFilters()` — Re-evaluates team/whitelist/blacklist filters across all players.

### Custom Character, Death & Reference Character
- `manager:RegisterPlayerCharacter(player, model)` / `manager:UnregisterPlayerCharacter(player, model)` — Manual character registration for `CUSTOM_CHARACTER_SYSTEM = true`.
- `manager:SetTargetDead(model, isDead)` — Manual death/revive toggle for `CUSTOM_DEATH_EVENTS = true`.
- `manager:SetLocalCharacter(model)` / `manager:GetLocalCharacter() -> Model?` — Overrides or retrieves the local character.
- `manager:GetLocalAnchor() -> BasePart?` — Cached root `BasePart` of the local character.
- `manager:GetPlayerFromCharacter(model) -> Player?` — Resolves owning `Player` via custom resolver, custom map, or `Players:GetPlayerFromCharacter`.
- `manager:GetTargetContext(model) -> table?` — Returns cached target metadata (`root`, `humanoid`, `limb`, etc.).
- `manager:SetSampleCharacter(model)` / `manager:GetReferenceCharacter() -> Model?` — Fallback sample rig and best available reference character.
- `manager:OnReferenceCharacterChanged(callback) -> RBXScriptConnection?` / `manager.ReferenceCharacterChanged` — Fires when the reference character changes.

### External Polling (Shared Heartbeat)
- `manager:SetExternalPoller(enabled, wakeFn?)` — Delegates periodic polling (custom health checks, pending watches) to an external scheduler (e.g., Limb Extender's demand-driven Heartbeat).
- `manager:HasPendingTickWork() -> boolean` — Returns `true` when `Step(now)` has active work.
- `manager:Step(now)` — Advances one polling tick.
