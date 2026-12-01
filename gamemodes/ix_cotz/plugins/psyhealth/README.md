# PsyHealth

`sh_plugin.lua` owns the PsyHealth value, its recovery, psychic damage, screen effects and status icon.

## Paranoia hallucinations

Below 50 PsyHealth, mutants that exist only on the affected player's client charge them, make one attack and
vaporize, whether or not it lands. Each vaporizes as the claw hit or miss sound plays, without finishing the
attack animation. They are bare client models: no damage, collision or networking, they cannot be shot, and
other players cannot see them.

| PsyHealth | Most at once |
| --- | --- |
| 40 to below 60 | 1 |
| 20 to below 40 | 2 |
| Below 20 | 3 |

The first arrives 4-10 seconds after dropping below 50. The gap between spawns shrinks from about 45 seconds
near 50 to about 12 near zero (±25%). They spawn 300-800 units away, outside the centre of the view, with a
clear line to the player. A chase that gets stuck or lasts 10 seconds ends with a swipe at the air.

None spawn while Psy Suppression is active, in noclip or in a vehicle. Recovering to 50 or gaining
suppression vaporizes active ones; death, character switching and the character menu remove them.

`cl_hallucinations.lua` holds the behaviour and tuning constants. Species come from the event controller's
natural encounters (`eventcontroller/sh_eventdefs.lua`) tagged for the current map; every species is equally
likely. Maps without a location tag prefix in `MAP_TAG_PREFIXES` have no hallucinations.

`cl_hallucinationdefs.lua` repeats each mutant's model, skin and attack timing because the entity classes set
them on the server. When a mutant joins a map's encounters or changes its model, update this file too;
a species without an entry is never hallucinated.

Movement is a straight line with wall sliding, small steps and ground following. There is no pathfinding.

### In-game checks

Use `/CharSetPsyHealth <name> 40` (also 20 and 5), ideally with a second player watching.

1. Mutants arrive from the sides or behind, run on the ground, attack once and dissolve into dark smoke.
2. Health, PsyHealth and armour do not change from an attack. Backing away during a swing still ends it.
3. The second player sees and hears nothing.
4. On each map, check models, run and attack animations, sounds and ground contact, especially controllers,
   the karlik, zombies and large mutants. Check indoors, on slopes, stairs and around props.
5. Set PsyHealth to 100, take psyblock suppression, die and switch characters during a chase: none remain.
