<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="../../../assets/logos/banners/game-adapters-banner.svg">
    <source media="(prefers-color-scheme: light)" srcset="../../../assets/logos/dark-ink/banners/game-adapters-banner.svg">
    <img alt="GAME ADAPTERS" src="../../../assets/logos/banners/game-adapters-banner.svg" height="76">
  </picture>
</p>

<p align="center">
  <a href="../../../README.md">← AXIOS</a> &nbsp;·&nbsp;
  <a href="../README.md">Limb Extender</a> &nbsp;·&nbsp;
  <a href="../../../lib/README.md">Shared Libraries</a>
</p>

---

Per-game adapter scripts automatically fetched and executed by [`core.lua`](../core.lua) when `game.GameId` matches an entry in `GAME_SCRIPT_URLS`.

## Built-In Adapters

| Game | `game.GameId` | Adapter | Key Executor Requirements |
|---|---|---|---|
| **Blackhawk Rescue Mission 5 (BRM5)** | `1054526971` | [`brm5.lua`](brm5.lua) | `getnilinstances` (plus `getthreadidentity` / `setthreadidentity`) |
| **Phantom Forces (PF)** | `113491250` | [`pf.lua`](pf.lua) | `getactorstates`, `create_comm_channel`, `getrenv` (optional `on_actor_state_created`, `getluastate`) |

---

## Blackhawk Rescue Mission 5 (`brm5.lua`)

Adapts Limb Extender for BRM5's custom actor replication and squad system.

### How It Works
- **Nil-instance service lookup:** Scans `getnilinstances()` for `WorldService`, `ReplicatorService`, and `ClientService`, requiring them temporarily at thread identity `2`.
- **Custom character & NPC tracking:** Enables `CUSTOM_CHARACTER_SYSTEM`, registers active world player models via `:RegisterPlayerCharacter` / `:UnregisterPlayerCharacter`, sets the active world container as an NPC directory (`AddDirectory`), and configures `NPC_DETECTION_MODE = "Smart"` with `NPC_FILTER` (`isBRM5AICharacter`).
- **Health, death & team resolvers:** Injects `CUSTOM_HEALTH_CHECK`, `ESP_HEALTH_RESOLVER`, and `CUSTOM_TEAM_RESOLVER` (watching `clientService.SquadChanged` to re-evaluate player filters live).
- **Clean lifecycle:** Snapshots all overwritten settings in `savedSettings` before applying overrides, and restores them + disconnects all `worldConns` / `bootConns` in `_customCleanup` / `_customDestroy`.

---

## Phantom Forces (`pf.lua`)

Adapts Limb Extender for Phantom Forces' parallel Luau actor architecture and custom rig system.

### How It Works
- **Parallel actor bridge:** Creates two comm channels (`recvId`, `cmdId`) via `create_comm_channel()`, executes an actor-side bridge script across existing `getactorstates()` (and newly spawned actors via `on_actor_state_created`), resolves `ReplicationInterface` and `HitBoxConfig` via `getrenv().shared.require`, and streams character/health/hitbox state back to the main state.
- **Custom hitbox mode (`_customHitboxMode = true`):** Bypasses `core.lua`'s default `BasePart` resizing and delegates hitbox sizing to `_customHitboxSync` (`syncHitboxConfig`), clamping axes to `PF_MAX_HITBOX_AXIS = 12` and mapping standard limb names through `MAIN_LIMB_ALIASES` (e.g. `HumanoidRootPart` / `UpperTorso` → `Torso`).
- **Custom resolvers & sample rig:** Generates a synthetic sample rig (`SetSampleCharacter`) for UI limb selection, tracks the local rig under `Workspace.Ignore`, enables `CUSTOM_DEATH_EVENTS = true`, and registers custom resolvers for team (`BrickColor` Phantoms/Ghosts), health, skeleton, bounding box, root part, and limb bounds.
- **Clean lifecycle:** Tears down actor comm channels, disconnects all connections, destroys the sample rig, resets `_customHitboxMode` / `_customHitboxSync`, and restores all saved extender settings in `_customCleanup` / `_customDestroy`.

---

## Authoring a New Game Adapter

1. Create `projects/limb-extender/games/<game>.lua`.
2. Register its `game.GameId` and raw GitHub URL in `GAME_SCRIPT_URLS` inside [`projects/limb-extender/core.lua`](../core.lua).
3. Accept the active extender instance via varargs and attach lifecycle hooks:

```lua
local extender = ...
if type(extender) ~= "table" then return end

local conns = extender:NewConnectionManager()

local function cleanup()
	conns:DisconnectAll()
	-- restore any overridden settings
end

local function setup()
	if extender._destroyed then return end
	-- bind game-specific hooks / resolvers
end

extender._customSetup   = setup
extender._customCleanup = cleanup
extender._customDestroy = cleanup

if extender:IsRunning() then
	setup()
end
```

See the full [Game-Script Authoring Contract](../README.md#game-script-authoring-contract) in `projects/limb-extender/README.md`.
