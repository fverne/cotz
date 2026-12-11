# Inactive reference code

This directory preserves unused plugins, backup effects, and superseded item definitions.
It is outside Garry's Mod and Helix runtime discovery paths.

The standalone Anomaly firearms and COTZ Anomaly reskins are in [weapons/anomaly](weapons/anomaly/).
Their Helix definitions are in [items/anomaly](items/anomaly/). To restore a firearm, copy its SWEP
and any parent SWEPs it inherits from to `lua/weapons/` and its matching item to
`gamemodes/ix_cotz/schema/items/newweapons/`. Keep the original filenames and restart the server.

See [the repository layout guide](../docs/repository-layout.md) for the source locations,
loading constraints, and active equivalents. Keep new backups here rather than inside active
`lua/` or `gamemodes/` directories.

The four replaced knife definitions are in [items/knives](items/knives/), with their NMRiH SWEPs in
[weapons/knives](weapons/knives/). The active `knife1` through `knife4` IDs now use GAMMA knives.

The `placeholder_zona_*.lua` files in [items/newweapons](items/newweapons/) record four deferred weapon ports.
