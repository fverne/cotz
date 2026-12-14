# Routine encounter location tags

`difficulty` remains the encounter field name, but its entries are now string location tags.
An event point stores `{position, name, locationTag}`. Matching and encounter quantities are unchanged.

| Map prefix | Map |
| --- | --- |
| `swamps` | `rp_marsh_cs` |
| `garbage` | `rp_garbage_cotz` |
| `waystation` | `rp_waystation` |
| `pripyat` | `rp_pripyat_remaster` |

Append one of `_outside_easy`, `_outside_hard`, `_building`, `_sniperspot`, or `_underground`.
For example, `difficulty = {"swamps_outside_hard", "waystation_building"}`.
Outside easy/hard retain the previous nearby/distant wilderness assignments.

Use `/eventadd "Area name" swamps_outside_easy` to add a point at your crosshair.
FTS presets and exports use the same strings. The separate `eventcontrolleradv` plugin is unchanged.

Existing saved numeric event-point codes (11–15, 21–25, 31–35) are converted on load and written
as strings on the next normal save. Positions, names, and unknown/custom codes are preserved.
Do not rerun first-time setup to migrate an existing world.

Run the tag/migration/export regression checks from the repository root:

```sh
luatex --luaonly gamemodes/ix_cotz/plugins/eventcontroller/tests/location_tags_spec.lua
luatex --luaonly tests/population_performance_spec.lua
```

## NPC spawn placement

Routine encounters prefer nearby ground nodes from `maps/graphs/<map>.ain`. The server reads and
caches the graph once per map/plugin load; it never writes or rebuilds it. `sv_spawnnodes.lua` reads
the version 37 format described by Valve's
[network graph serialization](https://github.com/ValveSoftware/source-sdk-2013/blob/master/src/game/server/ai_networkmanager.cpp).
It checks record bounds, link endpoints, finite coordinates and the engine's node count where available.
A different BSP revision produces one ordinary console notice, but the graph remains in use after
validation; manually authored graphs need not share the BSP's revision number. Unsupported, missing
or invalid graphs produce one console warning and use ordinary validated floor sampling. Reload the
map or plugin after replacing a graph.

Eligible nodes must have a ground-movement link to another ground node for `HULL_HUMAN`, the navigation
hull used by the current encounter actors. Hull-specific vertical offsets place candidates at the node's
actual floor height. Candidates stay within the encounter's 750-unit radius and 128 units vertically
of its authored point. Up to 24 nodes are tried randomly without replacement. A candidate needs a floor
within 18 units of its saved height, a ground normal of at least 0.7, and clear space for the encounter
actors. The shared clearance box is 112 units wide and 112 units high, covering current mutant collision
bounds (including the scaled hellhound) and human NPCs without requiring the old 256-unit headroom.

If the graph has no safe nearby candidate, spawning continues with up to 24 ordinary positions around
the event point, followed by a validated center position. The fallback retains the unobstructed sweep
from the center, checks for a floor from 32 units above to 128 units below the candidate, and rejects
prop-supported floors, steep slopes, solid starts, sky, blocked hulls and out-of-world positions.
Connected graph nodes may use authored static-prop walkways; arbitrary prop tops are excluded from
the fallback. There is no unchecked center fallback. An individual spawn is skipped only when both
the node candidates and ordinary floor checks fail. Fully rejected encounters do not issue PDA reports.

Routine encounter NPCs try another placement when their hull would overlap a queued mutant's
reserved hull. Queued mutants also recheck clearance immediately before creation for new blockers.
Population limits, player exclusion and pack ownership remain in effect. Existing event points and
saves need no migration. Advanced event dupes and scripted advanced-event spawns retain their own
behavior. Research-defence attackers request
nodes connected by ground links to their sampler's approach node. That search skips floor fallback
and can follow a route around obstacles between the spawn and sampler.

Psydog phantoms and controller zombies use the same placement service through the NPC base's
server-only `sv_summoning.lua`. Each owner declares a 256-unit `summonSpawnRadius`; node selection
and ordinary floor sampling center on the owner. Only the outward fallback sweep ignores the owner,
so the sweep can leave its occupied origin while final floor/clearance checks still reject overlaps
with it and earlier summons. Exhausted graph candidates still fall back to ordinary ground positions.
Summons register immediately against the hard population caps and retain their owner's pack,
including research-pack isolation. They remain immediate ability spawns with their existing slot
references, replacement rules, cooldowns and cleanup, rather than queued routine encounters with
player-exclusion checks. Outside COTZ, the NPC base retains the original summon offsets.

Run `luatex --luaonly tests/event_spawnplacement_spec.lua`, the population suite and the tag suite above.
For summoning, also run `luatex --luaonly tests/mutant_summoning_spec.lua` and the combat suite below.
The placement spec also accepts optional `.ain` paths to check installed graphs. In multiplayer, test
events near crates and rooftops, connected static-prop walkways, indoor ceilings, slopes, blocked node
positions and points without nearby nodes. Check fallback spawning and queued group separation too.
Check psydog and controller summons near props, in narrow spaces, without nearby nodes and at population
caps; kill/remove their owners and confirm summon cleanup and ordinary replacement timing.
Saved links improve placement but cannot guarantee a live route through dynamic doors, blocked links
or disconnected regions. These tests do not replace in-game movement checks.

## Garbage encounter tier

Garbage sits between Swamps and Waystation. Its shared encounters and 11 explicit `garbage_*` definitions use:

| Location | Encounters |
| --- | --- |
| Outside easy | 2–4 dogs; 2 boars; 3 flesh with 1 boar; 5 rodents; 1 cat; 1 izlom; zombies; 1–2 tarks; 1 spider; 1 sprig |
| Outside hard | 3 dogs with 1 pseudodog; 3 boars; 3 flesh with 1 boar; 1 izlom; 1 bloodsucker; 1 spider; 2 sprigs; radioactive zombies |
| Buildings | 5 rodents; 1 izlom; 1 bloodsucker; 1 snork; 1 spider; ordinary or radioactive zombies |
| Underground | 5 rodents; 1 bloodsucker; 1 snork; 1 spider; ordinary or radioactive zombies |

Ordinary zombies are 3 classic zombies and 1 babka. Radioactive packs are 3 classic zombies and
1 radioactive zombie. No Garbage mutant encounter uses `garbage_sniperspot`; that tag is reserved
for future sniper encounters.

Swamps no longer selects lone bloodsuckers, lone snorks, two-sprig encounters, radioactive zombie
packs, pseudodog-led dog packs, 3–4 boar packs, or the 4-flesh/1-boar
encounter. The swamp-controller encounter uses Swamps outside-hard and building points instead of
Waystation points, with one swamp controller and three zombified gunmen. Other controller variants
stay at Waystation and above. Other existing Swamps encounters remain.
The two-boar and smaller rodent encounters are removed from Waystation entirely. All 12 mutant
encounters that previously bridged Swamps hard and Waystation easy now bridge Swamps hard and
Garbage easy instead: `Dog1`, `Dog2`, `Dog4`, `rodent2`, `cat1`, `cat2`, `izlom1`, `zombies1`,
`tark1`, `tark2`, `spider1`, and `sprig1`. Their Waystation hard tags are also removed where present,
so those modest packs do not remain in the harder outside pool. Other location and map assignments
are retained, except `rodent2` moves its Waystation building assignment to Garbage and also covers
Garbage underground. Duplicate Garbage-only dog, cat and rodent definitions have been removed.
Human encounters are unchanged. The intended map progression is Swamps < Garbage < Waystation.

**FTS deployment:** `rp_garbage_cotz` still has no authored routine event points. Registering tags and
encounters alone does not populate the map. Place points with `/eventadd` in a multiplayer map
session, verify navigation and safe placement, then export the eventcontroller data into the Garbage
preset. Existing live worlds need those points added; do not rerun full FTS just for encounters.
Garbage has independent population target/cap overrides; unset overrides inherit shared values.

This defines an intended progression, not a measured difficulty score: NPC statistics and map geometry
still determine actual combat difficulty. Chimeras, pseudogiants, burers, psy-dogs, hellhounds and
controllers have not been added to Garbage.

## Aim and regional PDA reports

Living and zombified `npc_human_*` gunmen aim at the center of a chest hitbox in their enemy's active
hitbox set, or a stomach hitbox when there is no usable chest; many mutant skeletons tag their torso as
stomach. This applies to players, humans and mutants. Hitbox centers include their bone-local
offset, current rotation and model scale. If no torso hitbox has a usable transform, each shot chooses
a random hitbox and tries the remaining hitboxes if necessary. Targets without usable hitboxes fall
back to their world collision center. Positions are read for each shot; weapon spread, pellet count
and damage remain unchanged. The server `EntityFireBullets` plugin hook returns `true` to apply the
direction, following the engine hook contract.

Living humans (bandits, mercenaries, military and bandit melee) share `lua/entities/cotz_human_base`. Their
Think fires shots itself from the SWEP's `Primary` table, using `PLUGIN:GetHumanAimPosition`, and sets
`cotzManagedHumanFire` so `EntityFireBullets` leaves that direction alone.

Gunmen keep moving while they shoot at a target in range with a clear lane. Each firing move is a short
`SCHED_FORCED_GO` to a point picked around the target, because chase and cover schedules end as soon as the engine
sees the target in range. Firing moves always walk: living humans walk toward the target until they are within 60%
of their range, strafe inside it and walk back inside their role's `retreat` distance (riflemen and snipers).
Relocating still runs: chasing a target out of range, finding a line of fire, and the controller's pursuits and
regroups. Melee humans are not limited. Moves are 128-320 units, shortened before walls and dropped when there is
no ground under the goal. Shooters still crouch now and then between moves, and sneaking NPCs stand to take their
first shot. While firing, living humans keep their body on the target (`ENT:OverrideMoveFacing`) and the models'
`move_x`/`move_y` blend plays the matching walk, strafe or backpedal; the engine takes ground speed from that
blend. Zombified humans only walk straight at the target, up to 256 units at a time and no closer than 250 units,
face along their path and fire on the move only while it heads within 30 degrees of the target. Shot spread and
fire rate are the same moving or standing.

Melee bandits swing low-damage `DMG_CLUB` weapons. They hit only if the target is still in reach with a clear lane
when the swing lands. Zombified humans use the same base with `ENT.Undead`.

Human NPCs use the Anomaly STALKER playermodels, unmodified. `cotz_human_base/models.lua` lists the models of each
faction; edit it to curate them (every spawn picks one active line at random). Every model of the Anomaly Bandits,
Mercenaries, Military and Zombified Stalkers PM packs is installed in cotz_humannpc under its original
`models/flaymi` path, with its materials, so none of those addons is needed at runtime. The `zombied4d` models use
one material taken from the Duty PM pack, which the zombified pack lacks.
The NPCs play the model's
sequences through `ENT:TranslateActivity`. They use the `passive` poses while patrolling. Once engaged,
pistols use `revolver` poses, two-handed firearms `rpg` and melee `melee2`. Activities without a sequence (engine
reloads, rifle runs, cover) resolve to the closest locomotion pose instead of the T-pose. Ammo is counted on the
NPC, not the SWEP clip, because an empty clip makes the engine start its own reload. Shooters spend 0.6 seconds
switching to the aimed pose before their first shot. The arms are posed through
`aim_pitch` and `aim_yaw` toward the same hitbox position the bullets use (`ENT:AimAt`) instead of the engine's own aim, which
looked too high.

Shooters sometimes crouch for a few seconds while firing from at least 400 units away, and NPCs within 1,600
units creep toward targets that have neither shot them nor are fighting them (`ENT:IsTargetUnaware`). A creeping
NPC uses the crouched walk and stops when the target notices it. A player has noticed an NPC after shooting it or
looking straight at it (within about 20 degrees, with a clear view), and stays noticed for six seconds. Zombified
humans (`ENT.Undead`) never retreat, crouch or sneak.

Held weapons are separate props on the right hand's `RHand` attachment, and the engine's own weapon is hidden.
NPCs hold Anomaly world models (`models/flaymi/anomaly/weapons/w_models/`), which share one layout: barrel along +X,
top up, origin under the grip. `cotz_human_base/weaponprops.lua` shows each loadout weapon as its closest Anomaly
model and gives every gun the hand placement for its hold, fitted to the HK416 (two-handed) or the PM (pistols), without
measuring each grip. The grip sits in the closed hand with the receiver or slide just above the index finger. The placements were fitted against the rig's
idle_rpg and idle_revolver hand poses with the tools in `cotz_assets/packs/bandit_anomaly_anims/tools/weapon_placement`.
`pos` places the weapon model's origin and `ang` turns the model about it, so changing `ang` alone turns a weapon in
place. Bone-merge is not used because the rig flags no bones for it. `tests/human_weaponprops_spec.lua` checks that
every loadout weapon uses an Anomaly model. Give a new loadout weapon its closest Anomaly model and its hold's placement.

STALKER NPCs (`IsSTALKERNPC`) normally pass through each other so groups do not get stuck. Bullet traces
use the same `ShouldCollide` rules, so `ActorsBlockEachOther` keeps hostile pairs that include a living or
zombified gunman solid; otherwise their shots passed straight through mutants and rival humans. Allies,
mutants with undead, and mutant-only pairs still pass through. Mutant-only pairs ignore timed species
conflicts so the rule never changes without a refresh. Registering or removing a combat actor, and
unloading the controller, call `CollisionRulesChanged`. Clients keep the pass-through rule because combat
relations are server-only.

Routine encounter PDA chatter checks Mute's permission for the current map through
`CanReceiveMutantReports`: Swamps, Garbage, Waystation, then Pripyat. Delivery remains private to each
eligible character. Existing spawn frequency and chatter chance are unchanged.

Run `luatex --luaonly tests/contact_progression_changes_spec.lua` and the combat suite below. Live checks
need living and zombified gunmen against players and NPCs with different skeletons, low mutants at
different elevations, moving targets and cover, plus fresh/completed Mute characters on each map.
Standalone hitbox, matrix, vector and permission mocks cannot prove model hitboxes or multiplayer delivery.

## Proximity combat and squads

The activity manager tracks live `npc_mutant_*` and `npc_human_*` actors in spatial buckets.
Human actors do not count toward mutant population caps. Town vendors and unrelated NPC classes
remain outside this policy. `/PopulationStatus` reports awake/sleeping humans, mutant population,
queued spawns, active pack conflicts, regroup schedules issued in the latest update and searches
consumed in the latest search-budget tick.

Both participants in an NPC fight must be awake and hostile. Sleeping rivals become neutral to
engine targeting; target selection, retaliation, schedules and damage use the same server policy.
Direct damage from a mutant's death callback can hit eligible targets after the mutant dies.
Allied NPC damage is suppressed. Player damage wakes its victim. The existing wake/sleep distances
are 5,000/6,000 units, with 15 seconds of grace after player proximity or external damage. NPC damage
cannot extend that grace. Once players leave, grounded actors forget their targets, cancel offensive
work and sleep even if they were fighting. Airborne actors finish their movement before sleeping.

Bandits, mercenaries and military are internally allied and mutually hostile. Zombified humans ally
with undead mutants. Undead (zombies and zombified humans) side with mutants: they never fight or
damage mutants from any pack and do not join ambient pack feuds, but stay hostile to living factions. Spawned human squads alert nearby awake faction allies to threats (see below). Idle
followers regroup beyond 512 units and stop within 256; the living member with the lowest entity
index leads. Members outside 2,048 units return toward their encounter origin. Regrouping never
teleports or follows a sleeping leader; blocked attempts retry after ten seconds. Actual movement
requires the map's NPC navigation nodes.

Routine encounters and advanced events share one session-only pack identity per spawn group,
including queued mutants. Summoned creatures inherit their summoner's pack. Manual spawns get
singleton packs. Each research-defence wave has an isolated pack and retains its task-owned lifecycle.
Pack identities and feuds are not persisted or added to character data.

Research attackers carry their sampler as `cotzCombatObjective`, with `cotzCombatObjectiveRadius`
set to the task's disruption radius. When idle they run to the sampler's approach node, then toward
the sampler, and hold within visible disruption
range. This uses the same schedule handling as remembered pursuit, so normal mutant schedule selection
does not replace the approach with wandering. Visible or remembered enemies take priority; player
acquisition and retaliation apply inside the defence radius. Target loss or a player leaving that
radius resumes the objective. Cleanup clears the objective and leash along with ordinary pursuit state.

For research defence, verify attacks on the sampler before player contact, interruption by sight or
incoming fire, and return to the device after player contact expires. Check near-wall approaches and
that fighting a player pauses proximity disruption. Run the field-task suite alongside the combat suite.

Mutant packmates and separate packs of the same species stay friendly. Every 30 seconds, staggered
by pack, awake predators can hunt nearby visible herbivores/rodents with a 50% chance; otherwise
eligible different-species packs can feud with a 10% chance. One opponent pairing lasts 90 seconds,
followed by a 120-second cooldown. Range is 1,500 units. Research waves cannot join ambient conflicts.
The policy and tuning constants live in `sv_combat.lua`. `ai_disabled` stops ambient decisions and
regrouping; existing `ai_ignoreplayers` behavior remains supported.

Mutants and human NPCs keep their engaged player target instead of switching to a closer NPC,
retaliating against an NPC, or following a squad alert. Ambient mutant conflicts start only
when their leader is idle. Idle target acquisition still selects the nearest visible hostile inside the
existing detection range and forward cone (1,500 units/90-degree half-angle for mutants and
7,000 units/45-degree half-angle for humans).

Each actor remembers one player and their last observed position for ten seconds after contact.
Seeing that player or receiving damage from them refreshes contact. A remembered player can be
recognized from behind; after expiry, ordinary detection rules apply again. During occlusion actors
move toward the recorded position and wait there, rather than tracking the player's hidden movement.
Squad alerts never assign an enemy. Idle allies without player focus run toward the alerting actor's
observed position (a player's last seen position, or an NPC's position at alert time) for up to ten
seconds. Sight-based acquisition or retaliation against any eligible target ends the approach, as do
arrival and timeout. Alerts reset the ally's search cooldown and pause regrouping; repeated alerts
cannot reveal a hidden player's movement. Mutant-defence attackers use the same approach at spawn.
Regular visibility checks run at most once per quarter-second for the remembered player; target
assignments and damage also evaluate contact when they occur.

Target loss clears stale enemy memory and requests another search through the existing cooldown and
shared budget. Target acquisition and changes between visible combat and remembered pursuit clear
Lua/engine schedule bookkeeping once, without recursively selecting schedules. Mutant attacks, jumps
and grabs finish recovery before voluntary target switches or schedule refreshes. Player focus is
discarded on expiry, death, disconnect, observer/noclip mode, `ai_ignoreplayers`, actor sleep/removal,
and plugin unload. Player memory is session-only and does not change saves or population limits.

Player positions are cached, spatial cells update during the existing half-second maintenance pass,
and enemy searches/ambient decisions share the configured per-tick budget. There are no per-actor
maintenance timers or routine all-world/all-pairs relationship scans. Relationship caches and empty
packs/cells are cleaned through actor removal. Plugin unload wakes actors and restores recorded
pre-policy dispositions.

Run `luatex --luaonly tests/npc_combat_spec.lua` and the population/tag suites above. Multiplayer
checks still need mixed factions and mutant packs, sleep boundaries during melee/projectiles,
leader death and blocked navigation, task waves, and server frame cost at the configured caps.
Also check both NPC families while circling behind them, breaking sight around cover, introducing
closer rivals, and removing targets during attacks. Confirm that occluded pursuit stops at the last
known position and expires after ten seconds. A valid target with no usable navigation path remains
a map/navigation issue; the standalone suites cannot establish in-game movement correctness.

Visible unreachable targets receive a one-second grace period, then two position-based chase retries
two seconds apart. Recovery is per mutant and target, and applies to player and NPC enemies.
Engine unreachable-memory expiry alone does not replenish retries. Advancing
64 units toward the target while that memory is clear restores normal combat. Target movement of 64 units
in any direction resets recovery; returning within the mutant's existing melee range cancels it even while
engine memory is stale. Target loss, occluded pursuit and sleep discard recovery. Attack animations retain
their schedule protection, including jump windups before an animation begins.

An unreachable target no longer causes an indefinite ranged/leap-range hold. Jump-capable mutants first
test their actual launch velocity against server gravity, the target's vertical bounds, and a 16-segment
full-hull trajectory. A feasible jump starts the existing attack callback directly, bypassing only its
random jump roll. Species ranges, health restrictions, short/long jump selection, windups, cooldowns,
animations and damage remain intact. The feasibility test and actual launch share velocity calculations
and concrete definition fields. Normal reachable-target jumps retain their random rolls. Unchecked
random jumps and new ranged ability windups are suppressed during unreachable recovery/retreat.

If jumping cannot solve the approach and the two direct retries fail, unleased mutants commit to running
2000–3000 units from their starting position, away from the last observed target position. Up to four
grounded graph candidates within that band are retained. Missing or blocked graph candidates fall back
to grounded directional sampling; failed sampling or an exhausted search budget requests native flee
behavior instead of holding position. Failed escape routes retry every two seconds, while routes making
progress continue without restarts. Actual path connectivity still depends on the map's nodegraph.

Retreat owns movement until its escape distance is reached, or a 60-second timeout allows reassessment.
Target loss, sight changes and enemy-memory expiry cannot replace the retreat with pursuit midway.
The target's hidden movement is never used. Sleep discards the retreat. Native fleeing/wandering remains
the fallback where the map cannot supply a validated distant destination; a 2000–3000-unit route cannot
be guaranteed through disconnected or enclosed navigation.

`RunAI` returns `true` while native recovery/retreat paths are active, allowing the engine to execute
them. Previously its recovery early return prevented native schedules from advancing. Attack windups
and animations still suppress competing engine work. An airborne flag alone no longer blocks ordinary
schedule selection; physical recovery still waits for grounded actors.
See the [engine RunAI return contract](https://wiki.facepunch.com/gmod/ENTITY:RunAI).

`lua/entities/stalker_ai/sv_navigation.lua` is included server-side by the NPC base before schedules.
Its movement monitor checks active paths or validated ground destinations every half-second. A failed
chase to an elevated target alone does not diagnose a stranded mutant. Six seconds without
32 units of progress starts physical recovery: up to four local walk/descent attempts, three seconds apart.
Idle actors, intentional attack holds, attack windups, grabs, airborne actors, sleeping actors and disabled
AI do not trigger recovery. Combat-manager pursuit yields while physical recovery owns movement, and
arrival at a remembered player position or task device clears stale movement intent. Successful escape
walking preserves the target-approach budget so it cannot indefinitely restart the same failed chase.

Relocation is a last resort after failed walk attempts, retried at most once every ten seconds. It stays
within 512 units of the mutant and 128 units vertically. Destinations must have world support
under all hull corners, a walkable slope, a clear full hull, and no water/slime at the feet. Recovery uses
a previously traversed safe position or a lower local surface; it does not relocate onto an untested perch
at the same height. The current mutant and destination hull must be outside every player's and view
entity's PVS, and no player may be within 512 units of either position. Failed checks leave the mutant
in place. These conservative visibility checks may defer relocation even behind nearby cover.
Health, combat targets, pack identity, task ownership and rewards remain intact. All recovery state is
session-only; sleep clears movement recovery. Geometry scans share the existing search budget.
Timing and safety constants live in the navigation module and `schedules.lua`.

Run `luatex --luaonly tests/mutant_navigation_spec.lua` alongside the combat and population suites.
In multiplayer, check climbing onto and off static props, stationary perched players and mutants, repeated
small movements, target switching, short/long jumps and injured spiders. Also check mutants stranded on
static props, blocked or narrow descent routes, full-size pseudogiant hulls, water, players entering view
during recovery, observers, task-device arrival and server frame cost at population caps. Standalone mocks
cannot establish nodegraph route connectivity, model collision or multiplayer visibility.
This change does not repair map navigation.
