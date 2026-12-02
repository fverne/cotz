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
On connection it updates only the item definition ID in each affected database row. Item instance
IDs, inventory positions, owner fields and item data stay attached to the same row. The same mapping
updates stored vendor stock, dropped loot and pending rewards as those records load. Workshop
component IDs stay compatible with components already in circulation.

Deploy this change to all servers sharing the database at the same time and restart them so the
connection hook runs against the same set of item definitions on every server.
