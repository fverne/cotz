# Character storage

COTZ registers `progression`, `vendorStock`, `vendorRestockClaims` and `jobs` as separate
persistent Helix character vars. Their SQL columns use `MEDIUMTEXT`, with a maximum size of
16,777,215 bytes instead of `TEXT`'s 65,535 bytes ([MySQL limits](https://dev.mysql.com/doc/refman/8.4/en/storage-requirements.html)).
The type mapping lives in COTZ's `schema/sv_schema.lua`; it extends the installed database
type registry with the named `cotzMediumText` type before plugins register their vars.
The bundled registry accepts named keys, and SQLite gives `MEDIUMTEXT` text affinity.
There are no changes inside the Helix folder.

Progression retains owner-only replication through the progression library's validated snapshot API.
Vendor stock and restock claims use `bNoNetworking`; vendor menus receive separate stock messages.
Jobs retain their existing visibility and `GetJobs`/`SetJobs` API. Shared world unlocks stay in plugin data.
STALKERnet reads the separate progression var/column for favourite-contact statistics.

### What a save writes

`schema/meta/sv_character.lua` overrides Helix's `CHAR:Save`. Table columns are written only when their
contents changed since the last write the database confirmed; scalar columns are always written because
hideout and squad queries also update them directly. A failed write is never treated as confirmed.
A character var can define `GetSaveData(value, character)` to store a trimmed copy. The live table and
its networking are unaffected.

- `progression`: completed requests keep their completion, payout and benefit markers, nonzero counters
  and any queued rewards. Their rolled items, contributions and paid credit are dropped. Unpaid credit
  and `milestoneGroup` stages are kept. Open requests omit unit sizes of 1 and category names that match
  their pool. Town requests the player has not discovered or contributed to are drawn again on load.
- `vendorStock`: a full shelf is stored as `{maximum = n}`. Other shelves keep count, timer and credit.
- `knownProgressionTopics`: opening a progression conversation forgets completed topics, leaving at
  least one per contact so the contact stays known.

Existing rows shrink the next time each character saves. The dropped history cannot be restored, and
older code cannot read the shortened stock entries, so update every map server sharing the database together.
Run `tests/run.sh character_save vendor_stock`.

### Leftover world loot

Helix keeps `ix_items` rows when a server shuts down, but loot flagged `bTemporary` is never restored. The
`saveitems` plugin therefore records each map's temporary loot in its `temporaryitems` data file and deletes
those rows the next time the map loads. Rows are only deleted while they are still in the world, still
flagged temporary and not stored on a hideout floor (`cotzHideout`). Loot spawned after the last periodic save
before a crash is not recorded. Run `tests/run.sh leftover_loot`.

Rows left behind before this cleanup existed need a one-time delete. Back up the database and stop **every**
map server first, because loot currently lying on another map looks the same:

```sql
DELETE FROM ix_items
WHERE inventory_id = 0
  AND data LIKE '%"bTemporary":true%'
  AND data NOT LIKE '%"cotzHideout"%';
```

SQL column capacity does not increase Garry's Mod's roughly 64 KB net message limit. Initial owner
character snapshots and progression setter updates therefore use the schema's compressed, chunked
character transport. It uses Helix's bundled pON serializer to preserve numeric keys and engine value
types; reliable chunks assemble completely before client state is replaced. Other recipients retain
the installed Helix sync path. The server still fires `CharacterVarChanged` after progression commits.
No database migration or reset is needed for this networking fix. Deploy the shared schema library,
server sync override and progression storage library together, restart map servers and reconnect clients.

Run `luatex --luaonly tests/character_sync_spec.lua` and
`luatex --luaonly tests/character_network_spec.lua` for privacy, oversized snapshots, chunk reassembly,
consecutive characters and progression update coverage. Standalone compression is an identity mock
to exercise worst-case chunk sizes; live engine LZMA, reconnect/menu order and HUD initialization still
need multiplayer verification with a large saved character, character switching and a progression hand-in.

This storage change targets a fresh database, as requested for the planned database reset.
Helix creates the four columns at startup. No legacy migration or fallback is included.
Changing a registered type does not enlarge existing columns; deploying these files alone does
not convert an existing save. The generic `data` column and unrelated keys retain their type.

Run `luatex --luaonly tests/character_storage_spec.lua` for installed registration/save API checks
with mocked engine/database boundaries. Gameplay regression commands remain in the progression
and vendor plugin READMEs. Live multiplayer verification still needs selection, hand-ins, private
stock, saving, hideout entry, reconnect and cross-map transfer on the server.

The survival, stamina and psy health plugins restore player variables synchronously in
`PlayerLoadedCharacter`. Their save hooks copy player variables only for the active character after
that plugin has restored its values. Earlier load-time saves, including fresh town NPC initialization,
retain the character's saved values and defaults. Missing player variables also fall back to character
state; actual zero values remain valid. This prevents first-login saves from persisting uninitialized
zeroes or a previous character's stats. Delayed survival/psy state updates check that the player is
still valid and using the same character.

Run `luatex --luaonly tests/character_vitals_spec.lua` for first-login save ordering, character switches,
missing values, genuine zeroes and disconnect checks. In multiplayer, verify fresh character creation,
switching, reconnecting and saving during loading. Already persisted zeroes are not automatically
reset: an administrator can use `/CharResetValues` while playing the affected character to restore
its stats. That command also restores health and clears radiation and drunkenness; no further wipe
is needed.

Reputation and karma use their existing character vars as the server's source of truth. Custom rank
names remain in character data under `repOverride`. The `karmarep` player APIs update character state
immediately and mirror changes to the existing player net vars for client display. Character saves
never copy those display values back into storage, so early town initialization/reward recovery and
saves of inactive characters cannot replace saved values with zeroes or another character's values.
Server callers should use `client:addReputation(amount)`, `client:setReputation(amount)`,
`client:addKarma(amount)` and `client:SetRepName(name)`; writing the player net vars alone does not
change persistent state. `SetRepName(0)` removes a custom rank name.

Run `luatex --luaonly tests/character_reputation_spec.lua` for both load-hook orders, load-time rewards,
character switches, missing display values, admin edits, fractional reputation, karma clamps and
save/restore checks. Restart all map servers after deployment; hot reload can retain the removed
legacy save hook. Verify reconnect, character switching, task/kill rewards, admin edits and cross-map
travel in multiplayer. Existing saved values and database fields are retained. Reputation already
overwritten with zero needs a known value from a backup or administrator correction using
`/CharSetReputation`; this fix cannot reconstruct it.

## Firearm renames

`gamemodes/ix_cotz/schema/libs/sh_firearm_migration.lua` lists the old and new Helix item IDs.
On connection it updates the item definition ID in each affected database row. Item instance
IDs, inventory positions, owner fields and item data stay attached to the same row. The same mapping
updates stored vendor stock, dropped loot and pending rewards as those records load. Workshop
component IDs stay compatible with components already in circulation.
Saved `deagle44` firearms, barrels and receivers migrate to their `taurusragingbull` item IDs.

For the GAMMA catalogue cleanup, retired items map to a variant with matching ammo, fire modes and
shot timing. When the destination has a smaller magazine, the first equip returns excess rounds as
an ammo item. The ID and ammo marker are written together, so reconnecting to the database can retry
the migration safely. Previously owned copies of restored variants keep their original IDs.

Deploy this change to all servers sharing the database at the same time and restart them so the
connection hook runs against the same set of item definitions on every server.

### One-time buyback of removed firearms

The same file handles the removed guns once, flagged `firearmReplacements2026`. These are not permanent
renames, so a later item may reuse an old ID.

On database connection every owned copy of a removed gun is deleted and its character is paid what Gasket
would have paid: 30% of the old price, scaled by durability (minimum 5%). Fitted suppressors and loaded rounds
are paid at 30% too, and a fitted optic is returned as its GAMMA replacement. Removed barrels and receivers pay 30% of their old price. The owner is the inventory's
character, or otherwise the last character to handle the item (shared containers and the floor). Items no
character has handled stay in the table and never load. Each payment is printed to the server console.
Players get no in-game notice. The former merged `m4a1` item becomes `m16a4`.

### Retired ammunition

The firearm migration maps saved .410 boxes to 20-gauge buckshot and .300 Winchester Magnum boxes to the
corresponding .338 Lapua load. It keeps the saved stack quantities and remaps pending rewards, drops and vendor
stock through the same item-ID mapping. Loaded rounds count as the replacement calibre. The Contender's saved
alternate-load code now selects 20 gauge.

### Retired optics

The same pass replaces every non-GAMMA optic. The old items and definitions are gone.

| Old optic | Replacement |
| --- | --- |
| Trijicon RMR | Docter Sight III (1x) |
| King Arms MR | SIG Romeo8 (1x) |
| Kobra | EKP 8-18 (1x) |
| Aimpoint Micro T1 | Aimpoint ACRO P-1 (1x) |
| EOTech | Vortex UH-1 Gen II (1x) |
| C-More | Holosun HE510C (1x) |
| Aimpoint CompM4 | Aimpoint PRO (1x) |
| Schmidt ShortDot (2.5x) | ZF 3x |
| PU scope (3.5x) | ZF 3x |
| ACOG (4x) | ELCAN SpecterDR |
| PSO-1, PSO-T (4x) | PO4x34 |
| 1P29 (4x) | SUSAT |
| Nightforce NXS (8x) | Leupold Mark 8 |

A fitted optic becomes the listed replacement, or else the closest GAMMA magnification the gun accepts (never
more than twice or half, and never swapping a dot for a scope). Otherwise the listed replacement is saved to
the character and added to its inventory on load; if there is no room it is retried on the next load. Some guns
accept no GAMMA sight and therefore have no optic option. `weapon_attachment_profiles.lua` still lists the old
IDs for placement; item registration filters them out.

Unclaimed copies are not paid for. Vendor stock, pending rewards and the dropped-item pool switch to a
similar gun instead:

| Removed ID | Becomes |
| --- | --- |
| `lugerp08` | `p99` |
| `m1917` | `tokarev` |
| `mr96`, `swr8` | `mp412` |
| `swmodel29`, `mateba` | `taurusragingbull` |
| `taurusjudge` | `grizzly` |
| `sw500` | `deagle` |
| `kp31` | `skorpion_9x19` |
| `mp40` | `mp34` |
| `w1895` | `winchester1873` |
| `dp28` | `rpk16` |
| `m4a1` | `m16a4` |

Vendor stock and pending rewards convert once per character, and the dropped-item pool once per map. The flags
live in each server's `data` folder. Stop every server sharing the database before deploying, then start them
one at a time: a running server would overwrite the paid money, and two starting together could pay twice.
Back up the database first; the buyback is not reversible.
