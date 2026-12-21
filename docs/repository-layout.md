# Repository layout

The repository contains the CotZ schema, a bundled Helix framework, shared Garry's Mod resources,
developer tools, and inactive reference code. The October 2026 organization pass inventoried all
2,432 files outside Git metadata and relocated 252 files: 67 active files and 185 inactive files.
Moved Lua files retain their original contents; loaders, documentation, and tooling use the new paths.

| Location | Contents and placement rules |
| --- | --- |
| `gamemodes/helix/` | Bundled framework. Keep its upstream structure and loader conventions. |
| `gamemodes/ix_cotz/gamemode/` | Gamemode entry points. |
| `gamemodes/ix_cotz/entities/` | Schema overrides of Helix entities and weapons. Names are registered class IDs. |
| `gamemodes/ix_cotz/schema/` | Schema hooks, metadata, factions, language, interfaces, and shared libraries. |
| `gamemodes/ix_cotz/schema/items/` | Active item definitions and bases. Immediate folder names select `base_<folder>`. |
| `gamemodes/ix_cotz/plugins/` | Gameplay systems. Folder names and standalone filenames are persistent plugin IDs. |
| `lua/autorun/` | Automatically loaded entry points for bundled resources. |
| `lua/cotz/` | Standard-Lua data files included explicitly, such as the [attachment placement](attachment-placement.md) policy. |
| `lua/cw/`, `lua/ecw/`, `lua/tfa/` | Weapon framework support at paths expected by those frameworks. |
| `lua/entities/`, `lua/weapons/`, `lua/effects/` | Registered entities, SWEPs, and effects; paths determine class names. |
| `lua/entities/stalker_ai_poltergeist/`, `lua/entities/ent_cotz_orb/` | Shared poltergeist base and mutant projectile; see the [mutant base](mutant-base.md#poltergeists). |
| `lua/entities/stalker_ai/` | Shared mutant base: combat, sleep, navigation, declarative abilities and flight. See the [mutant base](mutant-base.md). |
| `lua/stalkernpcbasevars.lua` | Shared NPC definitions included by the NPC autorun files. |
| `particles/`, `tools/` | Particle files shipped with this addon, and the scripts that generate them. |
| `docs/` | Project guides and balance tooling, inputs, historical baselines, and tests. |
| `tests/` | Standalone Lua regression checks. |
| `.github/workflows/` | Balance export, import, and validation automation. |
| `archive/` | Inactive source retained for reference, outside runtime discovery directories. |

The shared `schema/libs/sh_itemproperties.lua` and client `cl_itemproperties.lua` own numerical item
readings and their PROPERTIES rows across inventory, vendor, equipment and world tooltips.
See [item properties](item-properties.md) for conversion scales, providers and checks.

The client schema library `schema/libs/cl_cotzui.lua` owns shared COTZ UI styling. It loads before
gameplay plugins through the existing library loader. See [UI and HUD style](ui-style.md).

The client schema library `schema/libs/cl_cotzicons.lua` owns `ix.cotzIcons`: the shared icon palette and
the tints for greyscale icons. The UI icons are the white-peaked greyscale GAMMA set in
`cotz_ui/materials/cotz/gamma_icons/` (19 px). Item actions, `equipIcon` and `upgradeIcon` use those paths;
the inventory menu tints them gold through `ix.cotzIcons.SetMenuImage`. Gold is the menu button colour.
Tooltips use `ix.cotzIcons.propertyColor` or a reading's own `ix.cotzIcons.palette` colour, and item tiles use
`equippedColor` and `unequippedColor`. A new icon must be greyscale with white as its brightest tone, since
the tint multiplies it. The set is built by `work/2026-12-01-cotz-gamma-ui-icons/scripts/build_icons.py` in
the `cotz_assets` repository; glyphs GAMMA lacks are older COTZ glyphs placed in a GAMMA frame.

The legacy `tundrasuppressor` item and `md_tundra9mm` attachment IDs now display as the GAMMA 9mm
Suppressor; their IDs remain in use by saved items and weapons.

`schema/libs/sh_suitappearance.lua` and `sv_suitappearance.lua` own `ix.suitAppearance`: worn suit
models, finishes and named bodygroups, the shared vest-based skin lists, and the load-time migration
of characters from the legacy playermodels. See [suit playermodels](suit-playermodels.md).

`schema/libs/sh_economystats.lua` owns persistent per-character cash-flow counters and the admin
scoreboard field list. Transaction owners record successful cash payments; simplecrossserverdata
sends summaries only to administrators. See its [economy dossier guide](../gamemodes/ix_cotz/plugins/simplecrossserverdata/README.md#administrator-economy-dossier).

`schema/meta/sh_itemstack.lua` is explicitly included by `sh_schema.lua` and adds stack-merge helpers
to the item meta (`GetStackCombineTarget`, `CombineStack`, and the overridable `CanStackWith`,
`GetStackQuantity` and `GetStackCapacity`). They add no action: only items whose definition or base
declares `ITEM.functions.combine` can merge stacks, so use-count items such as medicine stay separate.

`plugins/ammo.lua` also merges ammunition automatically. When a box enters a character's inventory, one tick after
`InventoryItemAdded`, its rounds top up existing boxes of the same ammo type, fullest first, up to `maxStack`.
Any overflow stays in the new box. Stashes and other containers do not auto-merge, and stacks locked by a pending
hideout operation are skipped. A new Split stack is exempt once through the `cotzKeepSeparate` item data.
Run `luatex --luaonly tests/ammo_stacking_spec.lua`.

`schema/meta/sv_character.lua` is explicitly included by `sh_schema.lua`. Its owner-sync override
keeps legacy personal vendor stock/history keys out of the initial character network payload;
other recipients retain Helix's normal visibility rules. The automatically loaded shared library
`schema/libs/sh_characternetwork.lua` sends owner snapshots through compressed, reliable 60,000-byte
chunks and creates the client character only after reassembly. Progression's setter uses the same
transport for owner-only updates. This avoids the single-message limit without truncating saved state.

Progression and personal vendor stock now use separate large character vars. Their owning plugin
libraries register them; `schema/sv_schema.lua` supplies the SQL type before plugins load.
See [character storage](database/README.md) for the fresh-database deployment requirement.

The schema character loader in `schema/derma/cl_charload.lua` disables character actions for an empty
selection and revalidates selection after its slide animation. Deletion acknowledgements refresh the
list and return an empty loader to the main menu. Run `luatex --luaonly tests/character_menu_spec.lua`;
also verify last-character deletion, creation and deletion during selection transitions in multiplayer.

For item descriptions and NPC prose, read the [writing guide](writing-guide.md) and its
[curated references](writing-references/README.md). Detailed examples live in the repository;
NPC-specific voice notes remain in the existing [contact profiles](npc-overhaul/contacts/README.md).

`gamemodes/helix` is kept identical to upstream Helix (NebulousCloud/helix `992ac4e3`, apart from Git
line-ending normalization), so it can be updated by replacing it. COTZ changes to framework behavior
live in `ix_cotz` and load after the framework. Schema libraries and meta files redefine framework
functions: `schema/libs/cl_ikon.lua` (icon renderer), `schema/libs/sv_mysql.lua` (`mysql:RawQuery` error
text), `schema/meta/sh_inventory.lua` (`Inventory:Iter()` yields multi-slot items once) and
`schema/meta/sv_player.lua` (`SetWepRaised` takes a `raiseDelay`; CW 2.0 switches pass `0`).
`schema/libs/sh_item.lua` wraps `ix.item.Instance` so a definition's `PrepareInventoryItemData` can
adjust new saved data, and `ix.item.New` so a definition's `GetInventoryFootprint` sizes each instance
from its data when `width`/`height` are read. The attachment base uses both to keep saved footprints.
A schema plugin with the same unique ID as a bundled plugin loads into the same `PLUGIN` table after it. It can
replace methods, `net.Receive` handlers and `properties.Add` entries without editing the bundled file.
COTZ does this in `plugins/mapscene.lua`, `plugins/typing.lua` and `plugins/persistence.lua`. Upstream
iterates framework inventories with `Iter()`, which unlike `GetItems()` does not enter bag inventories.
COTZ has no bag items (`base_bags`/`isBag`), so this is equivalent; adding bag items would require
revisiting those framework loops.

`plugins/mapscene.lua` extends the bundled map scene plugin with camera visibility support. While a map
scene is rendering, the client reports its final camera origin at most four times per second. The server
rate-limits reports, validates them against configured static positions or moving camera segments (with
16 units of tolerance for mouse parallax and network rounding), and adds that origin through
`SetupPlayerVisibility`/`AddOriginToPVS`. This keeps entities visible around the camera independently of
the player's spawn position. Closing the menu clears the extra origin; reports also expire after two
seconds without a refresh. Saved scene formats and camera selection remain unchanged. It wraps the
bundled plugin's own `CalcView`, because that method's return can prevent other plugins from observing
the active camera. Run `luatex --luaonly tests/mapscene_visibility_spec.lua`. In multiplayer, verify
distant static and moving scenes, scene transitions, reopening character selection with a loaded
character, and returning to gameplay with two clients.

`plugins/typing.lua` makes the bundled typing plugin accept indicator clears during its 0.2-second update cooldown,
so quickly sending or cancelling a message cannot leave a typing/talking label behind. It tracks active
indicators per player to suppress duplicate clear broadcasts and resets that state on spawn. It
replaces the bundled `ixTypeClass` receiver and cooldown under the same plugin ID.
Run `luatex --luaonly tests/typing_indicator_spec.lua`. In multiplayer, verify sending and cancelling
short messages, changing chat classes, respawning, and clearing after a viewer leaves the sender's PVS.

## Gameplay supporting files

Paths below are relative to `gamemodes/ix_cotz/plugins/`.

| Location | Purpose |
| --- | --- |
| `jobsystem/definitions/` | Editable job definitions, field point pools/mechanics, reward settings and kill-credit rules. |
| `jobsystem/libs/` | Early definition bootstrap, shared registry/field APIs, tool-job callbacks and task rewards. |
| `jobsystem/sv_*.lua` | Explicitly loaded character jobs, NPC offers, field assignment/actions/runtime and cargo protection. |
| `jobsystem/integrations/sh_dialogue.lua` | Task offers, reward choices, and their dialogue networking. Formerly `dialogue/libs/sh_taskrewards.lua`. |
| `townnpcs/definitions/` | Editable town contact jobs, sparse progression trees, dialogue prompts, pools and field sites. Installed after existing registries load; see the plugin README. |
| `progression/definitions/` | NPC milestones, shared definitions, and requirement pool data. |
| `progression/libs/` | Progression state, requirements, rewards, services, and world unlock APIs. |
| `randomitem/pools/` | Weighted loot tables for world spawns, caches, rewards, vendors, and events. |
| `randomitem/libs/sh_randomitems.lua` | Random item selection API and explicit pool loading. |
| `firsttimesetup/presets/` | Map-specific setup data, loaded explicitly by `sh_plugin.lua`. |
| `dialogue/libs/` | Dialogue registration, option ordering, and conversation APIs. |
| `vendor_adv/definitions/` | Individual vendor appearances, identities, base items and dialogue bindings; explicit includes in libs/sh_npctemplates.lua. |
| `mutantdefense/` | Scheduled Supply-truck wave defense using research sites/spawn placement, tracked AdvDupe2 scenes, local announcements, character rewards and trader supplys; dialogue integration lives in `dialogue/integrations/sh_mutantdefense.lua`. |
| `dialogue/libs/sh_towncontacts.lua` | Shared current town work/progression actions; NPC root actions are declared in conversation files. |
| `dialogue/dialogue/` | NPC conversation definitions, discovered by the custom dialogue loader. |
| `hideouts/sv_*.lua` and `sh_*.lua` | Personal/squad interiors, trader location claims and progression purchases, specialized containers, floor allowances, rank access, squad shop, economic adapter and saved travel. |
| `sherpas/` | Reusable player/squad quartermasters, instance trading panel, stock persistence and dialogue; retains plugin ID `sherpas`. |
| Other plugin `items/`, `entities/`, `derma/`, `libs/` | Files owned by the corresponding gameplay feature. |

`suits/` owns tiered replaceable gasmask filters, their shared/server modules and immediate
`items/gasmaskfilters/` definitions. Concrete headgear declares exact compatibility; closed-respiratory
suit families use small, medium or large air tanks; Technut refills filters and tanks. See the [filter guide](../gamemodes/ix_cotz/plugins/suits/README.md).

`weaponservice/` owns the technician weapon workshop with 236 exact-model barrel and receiver definitions,
four salvage families, the reviewed firearm tier catalogue, fixed recipes, durability rebuilding,
condition-sensitive dismantling and acknowledged pending output delivery. Its two concrete item
folders remain at immediate discovery depth. Technician dialogue is installed after plugins load;
ordinary weapon cleaning stays in progression services. See the [workshop guide](../gamemodes/ix_cotz/plugins/weaponservice/README.md).

CW firearms select `reload_empty` when the clip starts at zero and `reload` when rounds remain.
Models with one reload sequence share its timing. Set `ReloadTime` and `ReloadHalt` (and their
`_Empty` counterparts) from the point where the corresponding model sequence returns the weapon
to its ready pose. Enter these values at normal playback speed. The base applies `ReloadSpeed`.

Draw and holster use the weapon model's sequences. The CW base suppresses its procedural lowering
pose during these sequences. Switching cancels the pending reload and starts the holster sequence
when the weapon has one. Completed magazine loads, shell inserts and launcher loads keep their ammo.
The client restarts the draw if a confirmed weapon switch leaves the CW viewmodel in its holster
pose. Check repeated hands-to-firearm switches in multiplayer with and without the physgun or toolgun.
Clients time the third-person gesture from replicated reload start and end times. Magazine reloads
use the ready time. Round-by-round shotguns sample `reload_shotgun` by stage, showing one insertion
per shell and the pump when an empty shotgun plays its closing animation. A loaded shotgun returns
to its hold pose after the final insert. Models without `reload_shotgun` fall back to their usual
gesture during the opening and inserts.

Use separate authored sequences where the model has them. When both sequences use the same
motion and the chambering action has matching entry and exit poses, `ReloadChamberCuts` can
omit that motion when rounds remain. Index cuts by the actual sequence name and set `from` and
`to` in model seconds. The base removes that interval from ammo, fire, and viewmodel timing.
For a single composite reload sound at time zero, it also stops the recording at `from` or at the
optional `soundEnd` before the chambering cue. Validate the magazine is seated before the cut.

Round-by-round loaders can declare `reload_start_empty`, `insert_empty`, and `reload_end_empty` for
models with different stages. Set `ReloadStartTime_Empty` and `ReloadFinishWait_Empty` for the
corresponding sequences. The server credits each round when its insert animation finishes.
`ReloadStartLoadsRound_Empty` counts a round inserted by the opening animation. Set
`ReloadStartChambersRound_Empty` if that animation also chambers the round.

`gearcustomization/` owns the vendor appearance service, shared appearance API, menu
and icon rendering. Concrete `gear` and `newbags` items declare approved variants.
The standalone schema PAC integration carries equipped instance descriptors; see the
[gear customization guide](../gamemodes/ix_cotz/plugins/gearcustomization/README.md).

Schema libraries formerly named after their authors now have functional names:
`schema/libs/sh_gameplay.lua` contains general gameplay helpers and commands, and
`schema/libs/sh_util.lua` contains shared utility overrides and turn-in valuation.

## Loading constraints

Helix includes a plugin's `libs/` and `derma/` files and discovers its items and entities before
running `DoPluginIncludes` and then its `sh_plugin.lua`. Definitions and presets have explicit
includes in their owner's entry point, in the original order. Loot pools have explicit shared
includes in `sh_randomitems.lua`; files without realm prefixes need the explicit `"shared"` argument.

The dialogue library explicitly loads the job reward integration before registering its
`DoPluginIncludes` callback. That order lets NPC conversations receive reward topics during their
initial registration, even though the job system plugin loads later. Loading the integration only
from `jobsystem/sh_plugin.lua` would miss those conversations.

Standalone plugins remain at the plugin root. Helix loads folders before standalone files, so
converting every standalone plugin to a directory would change initialization order. Plugin IDs
also select persisted data and enabled/disabled settings.

Item folders such as `newammo`, `newbags`, and `newweapons` retain their names because those names
select `base_newammo`, `base_newbags`, and `base_newweapons`. Item files retain their names and
base relationships. Entity and weapon framework paths likewise remain stable. New organizational
folders inside `items/` cannot be assumed to load recursively.

Generated GAMMA firearms and launchers load from `newweapons/`. The GAMMA 0.9.5 catalogue review
keeps 358 of the 488 audited firearm items. The active catalogue favours variants found in GAMMA's
starting loadouts, NPC equipment, stashes and authored rewards, with separate items for different
ammo, fire rates and fire modes. Equivalent variants grouped under the same item share a
representative, and saved copies migrate through the [firearm ID mapping](database/README.md#firearm-renames).
Item and SWEP names use the firearm model, with the alternate calibre or fire mode where applicable.
Variants that differ only in firing cadence can share a display name.
GAMMA melee items load from `miscweapons/`, with knives using COTZ's knife slot and poaching system.
The Q menu’s Items and Weapons tabs group active GAMMA and legacy COTZ firearms by ammunition.
When SWEPs share a world model and the same tuning and attachment choices, one Q-menu entry represents them.
A different calibre, capacity, fire mode, or handling stat keeps a separate entry.
Keep item categories aligned with the ammunition categories in `lua/cotz_gamma/categories.lua`.
GAMMA and ZONA damage and spread follow the original COTZ gun (its `master` values) of the same calibre and
weapon type, preferring one of the same name and then the nearest fire rate; fire rate, recoil and capacity stay
the port's. A port hosting an original COTZ gun carries that gun's values. Every 12.7x99 gun shares the PTRS's.
Calibre conversions set their own damage and spread in their `cotz_gamma/conversion.lua` config.
Every firearm item uses a GAMMA or ZONA model. Guns that were still on their `master` models were merged into
their GAMMA/ZONA equivalent (`RENAMES`) or kept their item ID on a GAMMA/ZONA gun or conversion.
Item width and height follow the equivalent `master` item (the item it replaced or the original of the same name,
when it is the same kind of gun), else the most common `master` size of its class (SMGs 3x2, rifles 5x2 and so on);
variants of one gun share a size.
The values come from `balance.py` in the asset repository's weapon-unification task.
The 9A-91 uses the existing `9a91` item ID. The 9x18mm PM uses `makarov` and the 9x19mm PM uses
`gamma_pm_custom_9x19`.

GAMMA and ZONA firearm SWEPs share one template, `lua/cotz_weapons/firearm.lua`; a config's `pack` ("gamma" unless
set) only chooses where the gun's models and sounds live and which per-gun hold data applies. The asset repository's
staging script keeps its source in `templates/firearm.lua`. A single-fire gun is labelled a bolt action when it
fires at 40 rpm or less, else semi-automatic, unless its action is a break, pump, lever or revolver.
New GAMMA ports use `lua/cotz_gamma/actions.lua` for weapon-specific reload states and
`lua/cotz_gamma/melee.lua` to configure melee weapons on `cw_cotz_melee_base`.
GAMMA's fitted hip pose in `lua/cotz_gamma/hip_pose.lua` keeps the fitted grip placement and on-screen roll
while pointing each firearm toward the center of the view. The hip transform eases out during ADS.
Three pistols with a tilted empty-idle animation have a separate correction in both hip and aimed idle.
After running the ZONA hip fit, run `refit_alignment.py` from the asset repository's `gamma-aim-alignment`
task before generating the Lua table.
Releasing aim lowers the viewmodel immediately, including during an aimed shot. Aim-only clips switch to hip idle
on release. Shot clips shared by both poses can finish playing as the weapon lowers.
GAMMA guns and melee weapons use `cotz_gamma/draw_ready_times.lua` to unlock actions once
the current draw sequence reaches its settling motion. The draw continues if no action interrupts it.
The table follows the compiled viewmodel and its sequence, including empty and one-round variants.
GAMMA firearm definitions can override this with `ready`. Sequences without a ready time use
their full deploy duration. Raising a CW weapon during a weapon switch uses CW's own deploy lock.
Refresh the table with `measure_ready.py` from the asset repository's GAMMA draw timing task
after adding or rebuilding draw sequences.
CW renders a magnified fixed scope as a full-screen reticle using the port's magnification.
Fixed 1x sights use the viewmodel
lens. The assets ship in four addons. `cotz_gamma_nato_models` and `cotz_gamma_pact_models` hold each side's gun
models, and `cotz_gamma_nato_matsounds` and `cotz_gamma_pact_matsounds` their materials and sounds. Pact covers
Soviet, Russian, Warsaw Pact and other Eastern-bloc designs. Optics follow the side that designed them.
Other attachment models, materials and reticles that both sides use are in Pact, as are those only Pact
uses. NATO keeps Western optics, the hands and the melee weapons. The asset tools
`tools/gamma_slim/gamma_slim_factions.py` (guns) and `gamma_slim_attachments.py` (attachments) decide each
side. The new ammunition types are available as spawnable items with provisional prices and stack sizes.

GAMMA variants with matching geometry can share compiled models and select a Source skin. The
`cotz_gamma/model_variants.lua` table selects viewmodels and worldmodels while the SWEP class retains
its weapon-specific attachment profile. Helix item and PAC3 models use the same world skin.

Obtainable GAMMA knives register as `knife1` through `knife4` in the schema's `miscweapons/` folder.
The unavailable knives retain `gamma_knife5` through `gamma_knife8`. The item ID migration updates
saved inventories and stock to the corresponding current IDs.

All active melee SWEPs (the NMRiH `tfa_nmrih_*` ports, `cw_anomaly_knife*`/`cw_anomaly_axe*` and the GAMMA
knives and axes) use `lua/weapons/cw_cotz_melee_base`, which extends Spy's "CW 2.0 - Melee" base
(`cw_melee_base`, Workshop 707343339, installed unmodified). The GAMMA knife items use the GAMMA SWEP
classes for equip, poaching times and PAC events. Primary fire is the only attack input: a tap releases the quick
`PrimaryAttack*` swing, and holding past `ChargeWindow` winds up the `SecondaryAttack*` swing, released
with the button. Models with `charge_begin`/`charge_loop` sequences play them while held; the others play
`slash_secondary` at normal speed and the client stops it exactly at `ChargeHoldTime`. The hit trace checks
the crosshair ray first and uses the swing hull when that ray misses. World hits leave a
server-side decal (`ImpactDecal` for blades, a material impact for blunt weapons).
Living hits produce blood and model decals after the server confirms the target took positive damage.
`PrimaryAttackImpactTime`/`SecondaryAttackImpactTime` count from the
start of the swing animation and `*AttackDelay` is the recovery from release. Swings need 20 stamina,
spend `punchStamina` and record it for the Looted suit perk. Damage also follows the base's backstab and
movement-speed bonuses and the `sv_tfa_nmrih_melee_multiplier` convar. `cw_cotz_nmrih_melee_base` keeps the
NMRiH ports' TFA-format `Offset` world-model placement and `ViewModelBoneMods`; their `SpeedDec` reproduces
TFA's `MoveSpeed` at the default 235 run speed. The GAMMA melee `holdPos`/`holdAng` world holds are fitted
offline from each viewmodel's idle grip (asset task `2026-12-01-gamma-melee-world-hold`); knives use a reverse
grip, blade out of the pinky end of the fist. Rebuilding them through the firearm staging would overwrite them.

GAMMA world models are at GAMMA's authored size or, where GAMMA's mesh is off-scale, the real gun's length, with
their origin on the firing hand's grip, so every gun with the same `holdAng` shares one `holdPos`. Optics,
launchers and built-in suppressors that only the world model has sit in its `addons` bodygroup, blank by default;
guns whose world mesh bakes a detachable suppressor or optic into the gun (the MP5K, Vepr-12, AK-105, SVD family
and others listed in the tool's `VIEW_WORLD`) get world models made from their viewmodels. Viewmodels that drew a
detachable suppressor all the time have it stripped, so only fixed suppressors and fixed scopes stay on by default. Viewmodels with 3DSS iron sights carry an `irons` bodygroup: option 0 shows the
sights, option 1 the folded sights or none. Their config's `ironsBodygroup` makes `cotz_weapons/firearm.lua` and
`smg.lua` set `SWEP.SightBGs`, so CW switches it while an optic is attached. Folded sights are skinned to the
`irons_off` bone, which `cw_base/cl_model.lua` scales to zero on those viewmodels, so an optic hides the sights. Each GAMMA item's `ITEM.pacData` draws
the holstered weapon on the player at its slot's shared anchor (back, hip, thigh or chest). The asset tool
`tools/gamma_world/gamma_world.sh` generates these models and values; rerun it after rebuilding a GAMMA gun.
GAMMA shots register at sound level 105 like COTZ's other weapons (suppressed 95), and `firearm.lua` gives the
`_empty` and `_one` variants of a handling animation their base animation's sound. Loudness lives in the WAVs, which
the asset tool `tools/gamma_audio` levels: a sound's Lua volume cannot exceed 1.0. A config's `cueEvents` play a
second sound inside a sequence that chains two GAMMA clips, such as a shotgun's first shell after an empty start.
`cotz_gamma/ammo.lua` fills CW's Ammo slot from the final calibre. Rifle and pistol ports use HP
and AP, 12 gauge has slug, tri-shot, dart and magnum buck, and 23x75mm has buckshot and slug.
The dedicated 20-gauge guns, Gauss batteries and RPG rockets each use one ammunition type.
Press C (the context-menu binding) while the gun is idle to cycle its Ammo slot. The CW customization
menu also shows this slot on inventory-managed guns. Optics and suppressors are managed through Helix
inventory items. Switching ammo returns loaded rounds to their matching box.

GAMMA shotgun definitions set pellet count and clump spread per model. The default loads fire nine
pellets for 12-gauge and 23×75mm and five for 20-gauge buckshot.

GAMMA ports use donor magazine sizes and shot delays where they keep the donor's chambering and action.
Semi-only pistols use their equivalent pistol's cadence on master. Damage and aim spread use the closest
master reference by chambering and barrel length. The AWSM and M98B use .338 Lapua, and the 5.45x39mm SKS
retains its separate class and calibre.
Firearms with new names use matching item filenames and migrate existing saves through
`schema/libs/sh_firearm_migration.lua`. Converted items use their model names in the interface.
Some GAMMA replacements instead keep their existing item ID and class: the legacy `shared.lua` includes the
donor SWEP and then overrides COTZ damage, ammunition and magazine size. Owners of removed guns are paid for them
a single time; see [database notes](database/README.md#one-time-buyback-of-removed-firearms).
A filename can distinguish separately balanced items with the same model name. Their inventory model, icon
camera and holstered PAC placement use the donor's art, and attachment fitting follows the donor model.
The former .410 ports fire 20-gauge buckshot (`20x70MM`). The Contender offers 20 gauge in its alternate
ammo slot. The six- and twelve-round Saiga-12s and the 20-gauge Saiga have separate items.
Saved .410 boxes migrate to 20 gauge. Saved .300 Winchester Magnum boxes migrate to the corresponding
.338 Lapua load. For other legacy calibre conversions, the first equip or character load unloads the stored
rounds as their original ammunition. The two former Henry items converge on one five-shell MTS-255 in the
secondary slot.
If the merged item conflicts with an equipped sidearm,
that sidearm stays equipped and the MTS-255 stays in inventory. The PPSh uses the GAMMA drum model
and its 71-round capacity. The standard SKS takes ten rounds of 7.62x39mm, and the `sks_545` takes
ten rounds of 5.45x39mm. Equipping a saved SKS returns any rounds above capacity or from an earlier
calibre. The MP-27 conversion merges into the standard TOZ-106, and the former IJ600 uses the
four-round TOZ-106 model. The Remington 870 conversions share one item. The TOZ-34 Special uses
the scoped model and fires 12-gauge shells.

Each concrete item declares `ITEM.longdesc` beside its regular description. The regular description
identifies the item; the long description adds background, sensory detail, or context without copying
that identification. Keep item-specific prose in the definition, and preserve live readings, saved
descriptions, and instructions when extending a custom `GetDescription()`. Inventory descriptions
include the extra prose; world descriptions retain their existing shorter presentation.
Check coverage and custom description rendering with `luatex --luaonly tests/item_descriptions_spec.lua`.

Cooked meal definitions declare prices at 144% of their corresponding raw meat's current `ITEM.price`,
using the raw item's `ITEM.meal` mapping. Both bases price by weight, and cooking preserves that weight.
Keep these prices explicit in each concrete definition when retuning the meat and meal families.

The 378 implemented items listed in the combined valuables and supply/job workbook are split across
`schema/items/valuables_test/`, `schema/items/valuable/`, and `schema/items/quests/`.
The `recovery_` and `supply_` filename segments have been removed, which also changes their
filename-derived item IDs. The kerosene container uses `value_kerosene_container` to avoid the
existing `value_kerosene` ID. `base_valuables_test` and `base_quests` inherit `base_valuable`,
so Helix discovers both folders normally and retains the shared valuable mechanics.
The 36 related boxes, bags, carriers, and smaller containers moved to `valuable/`; 82 selected
quest candidates moved to `quests/`. See [quest item candidates](quest-items.md) for their inventory
and selection criteria. These moves preserve filenames and item IDs. Quest IDs are excluded from ordinary loot and job hand-in pools. Bound town commission variants now reuse selected quest assets with separate `town_quest_*` IDs;
see [quest commissions](npc-overhaul/quest-commissions.md). Original valuable IDs are unchanged.
The workbook's existing-item comparator tab is reference data, not part of this group.

## Archive

- `archive/plugins/`: the former `!unused plugins/` tree (90 files).
- `archive/effects/`: the former `lua/effects_backup/` tree (6 files).
- `archive/items/`: former `old/` and `oldv2/` subfolders under kits, suits, and artifacts (89 files).
- `archive/weapons/`: the superseded melee bases `tfa_nmrih_base`, `tfa_nmrimelee_base` and
  `cw_anomaly_melee_base`, replaced by `cw_cotz_melee_base`.
- `archive/weapons/anomaly/` and `archive/items/anomaly/` hold the standalone Anomaly firearms and
  launchers, the COTZ Anomaly reskins, and their inventory definitions. Anomaly throwables and the
  GAMMA RPG-7 still use the shared `cw_anomaly_gun_base`.

Helix skips saved items whose definitions are archived. Their database rows can be recovered by
restoring the matching item and SWEP definitions. Restart the server and reconnect clients to load
the updated set of definitions.

Those nested item versions were already outside Helix's item discovery depth. They remain inactive.
Do not restore archived code by copying the entire archive into a live item or plugin directory;
review its identifiers and dependencies first.

Sherpas moved from `plugins/sherpas.lua` into `plugins/sherpas/` under the same plugin ID. Folder loading
now registers its derived entities/dialogue before standalone plugins; runtime access to hideouts and
advanced vendors is resolved after all plugins load. Its client trading panel resolves `ixVendorAdv`
when opening a window, after advanced vendor panels exist. See the [Sherpa guide](../gamemodes/ix_cotz/plugins/sherpas/README.md).

Command registration metadata belongs in shared loading so Helix chat completion can discover it.
Equipment, progression, job-reset and town command handlers remain server-side. `corechanges` owns
shared deployment defaults; schema `libs/sh_spawnpolicy.lua` provides map-threshold registration and
lookup. `eventcontroller/sv_combat.lua` owns encounter packs, combat eligibility and human regrouping;
`sv_performance.lua` retains mutant population accounting, spawn queues and maintenance scheduling.

Mutant attacks in `lua/entities/npc_mutant_*/` must support NPC enemies and target loss during windup.
Camera, stamina and freeze effects require player targets; grabs retain their own victim reference and
validate it before delayed effects or release. Controllers and spiders finish recovery after target loss;
Karlik projectiles use a local forward aim point when their target disappears.
Run `luatex --luaonly tests/mutant_target_safety_spec.lua`,
`luatex --luaonly tests/burer_stamina_spec.lua`, `luatex --luaonly tests/karlik_teleport_spec.lua` and
`luatex --luaonly tests/npc_combat_spec.lua`. Also verify mutant-versus-NPC fights, target removal during
windup, and player release after grabs or mutant death in multiplayer.

`lua/entities/stalker_ai/schedules.lua` owns mutant unreachable-target grace, bounded position retries,
and recovery when targets move or return to melee range. The base includes `sv_navigation.lua` server-side
before schedules for attack-position selection, grounded approach/withdrawal, movement monitoring and
conservative unseen recovery of stranded mutants. Concrete mutant definitions share leap-range values
and launch velocities between navigation and their existing attacks. Failed chases trigger persistent
2000–3000-unit retreats or feasible forced jumps; recovery keeps native engine schedules running.
Run `luatex --luaonly tests/mutant_navigation_spec.lua`
alongside the combat, population, field-task and summoning suites; verify static-prop encounters in multiplayer.
