# Metro mutants

26 mutants ported from Limakenori's Workshop addons, rewritten on the [mutant base](mutant-base.md). None of
the original Lua is used, and neither is its shared base, `lima_metro_base`.

| Workshop item | COTZ classes (`npc_mutant_` prefix) |
| --- | --- |
| [Watchmen and Lurkers](https://steamcommunity.com/sharedfiles/filedetails/?id=3559739917) | `watchman`, `watchman_alpha`, `watchman_red`, `watchman_injured`, `watchman_pup`, `lurker` |
| [Nosalises](https://steamcommunity.com/sharedfiles/filedetails/?id=3584952680) | `nosalis`, `nosalis_hunter`, `nosalis_radioactive`, `nosalis_deformed`, `nosalis_novosib`, `nosalis_female`, `nosalis_rhino` |
| [Dark Ones](https://steamcommunity.com/sharedfiles/filedetails/?id=3716093868) | `darkone`, `darkone_guard`, `darkone_king` |
| [Demons](https://steamcommunity.com/sharedfiles/filedetails/?id=3726834616) | `demon`, `demon_devil`, `demon_baby` |
| [Spiderbugs](https://steamcommunity.com/sharedfiles/filedetails/?id=3763365449) | `spiderbug`, `spiderbug_female`, `spiderbug_hatchling`, `spiderbug_spitter`, `spiderbug_electric`, `spiderbug_matriarch`, `spiderbug_small` |

All are admin-spawnable only, apart from summons: the rhino calls up to three nosalises and the matriarch
births up to six small spiderbugs. Natural spawns, hunting jobs and requirement pools are not configured.
Health, damage, resistances, reputation and harvest values are first-pass placeholders on COTZ's scale, not
the addons' numbers. Kill credit counts only the general predator, humanoid and psy groups.

## Structure

`lua/entities/stalker_ai_metro/` inherits `stalker_ai` and turns class fields into voices, melee tables,
auras, regeneration, pack calls and hit-and-run movement. The `stalker_ai_metro_watchman`, `_nosalis`,
`_darkone`, `_demon` and `_spiderbug` bases add family behaviour. The lurker, female nosalis, rhino,
matriarch and small spiderbug inherit `stalker_ai_metro` directly.

| Field | Meaning |
| --- | --- |
| `MetroModel`, `MetroHull`, `MetroSkins`, `MetroBodygroups` | Appearance and collision. |
| `MetroSwings`, `MetroReach`, `MetroDamage` | Melee attacks. `hits` are seconds into the sequence. |
| `MetroVoice` | Sound scripts for pain, death, idle, chase and melee. |
| `MetroResist` | `{damage type, multiplier}` pairs. |
| `MetroAura`, `MetroRegen`, `MetroRetreatSeconds`, `MetroCall`, `MetroMoveActivity` | Optional behaviour. |

Families build `ENT.Abilities` per instance in `MetroBuildAbilities`. GMod merges parent and child class
tables key by key, so a shorter child list keeps the parent's extra entries. That is why watchmen pick a
swing set by name and the Dark One guard sets unwanted powers to `false`. A class that replaces a family
table must supply at least as many entries.

## What each does

| Mutant | Behaviour |
| --- | --- |
| Watchmen | Howl once to bring up to four idle watchmen; adults leap. The injured one has no leap and the pup only bites; both run off between attacks. |
| Lurker | Pounces, runs off between bites and may burrow when hurt, surfacing behind its target. |
| Nosalis (male) | Runs off between attacks, except the deformed. The hunter leaps. Radioactive and deformed ones carry a radiation aura. |
| Nosalis (female) | Climbs, and screeches in a cone that damages PsyHealth. |
| Rhino | Charges in a clear line, crashing and staggering on walls and props; roars to call escorts. |
| Dark Ones | Cloak at range, sidestep when shot and regenerate. Powers: psychic blast, a blinding surge, a grab that freezes and drains, and the king's psychic pulse. |
| Demons | Fly. The demon swoops, the devil dive-slams, the baby only bites. |
| Spiderbugs | Climb. A flashlight held on one rolls it onto its back, where it takes double damage; climbers drop first. Fire hurts them more. The spitter spits acid; the electric one spits and discharges. |
| Matriarch, small | The matriarch births small spiderbugs. Small ones leave no corpse. |

A spiderbug only watches its current enemy's light: the engine flashlight, the headlamp or the handheld
torch, within 600 units and about 20 degrees of aim. Female spiderbugs need three seconds, males 1.5.

## Not ported

- Quick-time grabs and kill moves, including the demon carrying victims and nests, spiderbugs clinging to a
  player's screen, and the watchman clinging to large enemies.
- The Dark Child companion, its commands and Dark One speech. Dark Ones also do not take the player's
  camera, force weapon drops or control human NPCs.
- Neutral and warning behaviour, hearing, darkness blindness, eating, sleeping, mounting the rhino, door and
  window breaking, flinch and death animations, and player control.
- World entities: lurker holes and spawners, demon nests, spiderbug vents, cocoons and webs.
- The female nosalis hanging from walls (it uses COTZ climbing) and demons landing to fight (they stay in
  flight). Spiderbugs take no damage from ambient light and do not flee it.
- The "classic" Metro 2033 duplicates, the gameplay-identical skin spawn entries, and the Caspian
  spiderbugs, whose male and female models have no collision file for a corpse.

## Assets

Assets are in `cotz_mutantnpc` (779 files, 269 MB): the used models, their materials, particle files,
sounds and spawn icons, including what they need from "Metro Shared Assets" (3540423933). None of these
addons has to be subscribed. `lua/autorun/cotz_metro_mutants.lua` registers the sound scripts under their
original names, because the models' animation events play them by name. The asset repository's
`work/2026-11-30-metro-snpcs-port` holds the install, generation and verification scripts. The Workshop
descriptions credit 4A Games for the original assets and state no reuse licence.

Some gaps come from the addons themselves: two sound waves, a few particle materials, one female nosalis
specular texture and two baby demon sound scripts are not shipped anywhere. Six models also have `.phy`
checksums that differ from their `.mdl`.

## Checks

`tests/metro_mutants_spec.lua` loads all 26 classes with table inheritance, runs every ability, and covers
the grab release, flashlight flip, summon caps and rhino crash. It uses mocks. Verify in game:

1. Every class spawns with correct textures, stands on the ground at a sensible height, and walks, runs,
   attacks and idles without sliding or T-posing. Check hit timing and hull fit, especially the rhino.
2. Corpses ragdoll properly (watch the six `.phy` mismatches), keep their bodygroups and yield their harvest.
3. Leaps, pounces and howls; the lurker burrows and never surfaces inside geometry.
4. The rhino charges across slopes and stairs, strikes once, and never ends inside a wall or prop.
5. Dark Ones cloak and dodge; the grab freezes and always releases, including when the Dark One dies.
6. Demons fly, flap, swoop and slam without catching in geometry; their corpses fall.
7. Female nosalises and spiderbugs climb with a moving walk cycle and never stay stuck.
8. Flashlight flips work with all three light sources. Spit and discharge effects appear and stop.
9. Radiation auras stop at death, and summons respect the population limit.
10. Server frame time and client FPS with a mixed group.
