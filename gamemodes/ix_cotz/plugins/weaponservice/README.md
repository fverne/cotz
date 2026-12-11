# Weapon workshop

Technut and Boss offer **Weapon workshop** alongside existing repairs and weapon cleaning.
The workshop has fixed component exchanges, full durability rebuilds, dismantling and stored item
collection. Existing NPC, faction, progression and proximity access rules still apply. No additional
progression unlock is required. Restart the server and reconnect clients to load the new plugin/items.

## Player loop

- Carry a firearm to reveal its barrel and receiver recipes. Two identical firearms share one recipe
  pair. Each recipe detail lists ingredients required/carried and the commission. Missing ingredients
  leave the recipe readable but remove its confirmation action.
- Buy the two components in any order. Each costs 20% of the firearm's nominal definition price,
  rounded up, plus its fixed recipe. Repair discounts and provider-bound credits reduce the money
  commission; they do not replace ingredients. Components remain transferable between players.
- Choose the exact firearm instance and hand in one matching barrel and receiver. Both are consumed;
  durability becomes 100%, while cleanliness, ammunition and attachments remain unchanged. Equipped
  weapon durability is updated too. Fitting has no additional commission.
- Dismantling permanently removes an unequipped, unloaded firearm with no installed attachments and
  awards parts of its salvage family. The confirmation shows exact probabilities and current condition.
  It costs no money. A failed item removal awards nothing.
- Outputs awaiting inventory space remain saved. Collect them through either technician or let the
  character-load retry deliver them. Collect outstanding workshop items before starting another action.

There are 117 supported firearms, 234 exact-model components and four salvage items. Components
for merged firearms migrate to their surviving counterparts. Components
use the existing loose-mechanism model with explicit names and compatibility. Component item values
range from 20–200 RU, separately from technician exchange costs. Town vendors buy components through
buy-only catalogue rows; the workshop prevents vendors selling components to players. Salvage keeps
its vendor restriction. Player transfers remain available. The existing valuable
`value_weaponparts` and all current weapon IDs and saves retain their existing meanings.

Renamed ZONA firearms keep their existing workshop component IDs. The firearm migration maps saved
weapons, stock and pending rewards to the current item IDs while component recipes retain their identities.

The Mini-14, MSR and Marlin 1894C item IDs equip the 15-round ADAR 2-15,
.338 Lapua DVL-10 M2 Urbana and .357 Magnum Karabiner 98k, respectively.
Their workshop components use the replacement names and retain the original recipes.
On equip, the item base returns rounds above the replacement Karabiner's five-round capacity.
The Desert Eagle (.44 Magnum) uses item ID `taurusragingbull` for the workshop catalogue.
Saved `deagle44` barrels and receivers migrate to the corresponding `taurusragingbull` components.

## Tiers and salvage families

The reviewed catalogue in `sh_catalogue.lua` was seeded from highest-weight occurrences in
`task_rewards_weapons`, merging low/high variants and excluding melee tier 00 and commented tier 08.
Firearms removed from reward pools while awaiting a replacement retain their workshop tiers.
Counts for tiers 1–7 are 11, 10, 12, 17, 52, 7 and 8. F2000 resolves to tier 5.
Runtime audits warn about changed or conflicting loot tiers; they do not silently retune the catalogue.

Families follow cartridge and mechanism class, not primary/secondary equipment slots:

| Salvage item | Nominal value per part | Assignment |
| --- | --- | --- |
| `weapon_parts_pistol_smg` | 40 RU | Handguns, SMGs, pistol-cartridge carbines and .22LR rifles |
| `weapon_parts_shotgun` | 60 RU | Shotgun mechanisms, including .410 |
| `weapon_parts_intermediate` | 100 RU | Intermediate-cartridge rifles, including 9x39 and 5.56 Sako |
| `weapon_parts_long_rifle` | 150 RU | Full-power/heavy rifles, including Obrez and FN FAL |

All four families stack to ten, with quantity and per-part weight declared on each concrete item.
Drag matching owned inventory stacks together to combine them; excess stays in the source stack.
Different families cannot mix, and unacknowledged workshop deliveries cannot combine or be sold.
New dismantling rewards arrive as one quantity-bearing stack. Existing quantity-less saved parts
still count as one, and previously queued single-part rewards remain claimable without conversion.

Full-condition base expected yields for tiers 1–7 are 0.5, 1, 1.5, 2, 2.5, 3 and 4 parts.
A weapon with nothing left still keeps `salvageConditionFloor` (25%) of that yield. The rest scales with
condition: `yield × (0.25 + 0.75 × durability/100 × cleanliness/100)`, with both readings clamped to 0–100.
The integer portion is guaranteed; one fractional roll determines an extra part. Whole results do not roll.
For example, a tier-5 gun at 80% durability and 80% cleanliness yields two guaranteed parts and a
6.25% chance of a third. Tier 7 gives one part at 0%/0% and exactly four at 100%/100%.
Saved `wear` means cleanliness. Durability and cleanliness multiply, so a nearly broken gun yields close
to the floor however clean it is.

## Recipes and editing

Each concrete `items/weaponcomponents/sh_weapon_<kind>_<weaponID>.lua` explicitly declares identity,
descriptions, model, dimensions, weight, nominal value, weapon ID, component kind, commission rate
and recipe. Shared item bases provide category and valuable mechanics. Both item folders are at the
Helix loader's immediate discovery depth. `sh_plugin.lua` explicitly includes shared/server modules.
Dialogue installation runs at `InitializedPlugins`, after both technician conversations exist.

Recipes were authored against current unit prices. Complete rebuilds total roughly 61–73% of weapon nominal
price before earned discounts/credits, with 40% as commission. Low-value firearms omit expensive oil
or reduce fasteners/parts. Nuts and bolts consume individual saved quantity units across stacks;
oils and tool sets consume whole items. Tools in recipes are barter inputs and are consumed.
Barrels lean on wrenches, drills and cleaning stock; receivers on screwdrivers, mechanisms and repair
materials. Selections vary by weapon so one item does not carry every recipe. Expensive firearms add
basic, advanced or specialty tool boxes to keep hand-in counts manageable. Tools are consumed barter goods.
The F2000 receiver requires five intermediate parts, a precision screwdriver set, adjustable wrench,
assorted hand tools, loose weapon mechanisms and 5,700 RU commission before benefits. The barrel has a
separate recipe.

Component `ITEM.price` is the low nominal resale value, not commission plus ingredients. Keep it in
20–200 RU when editing recipes. Commission still uses the firearm's price and `commissionRate`.
Keep each full rebuild's commission plus ingredient value within the intended 60–80% review band.
The catalogue/budget spec detects drift. For a new gun, add an explicit tier/family catalogue entry
and two concrete component files; preserve existing IDs to retain saved compatibility.

Recipes mostly ask for stock that other hand-ins leave alone. Gun oil, lubricant, gun cleaner and gun
spray are in heavy progression demand and no recipe uses them. Loose Garbage salvage is treated as nearly
free and supplies a little over half of non-salvage ingredient value. The rest comes from lightly requested
supplies elsewhere: Alkaline Booster, military adhesive tape, tool boxes and Pripyat electronics.
The core wrenches, hammer, long screwdriver, repair materials, precision tools and hand drill have little
progression demand. Weapon mechanisms, assorted and large parts, the multitool, pipe wrench and cordless
drill have moderate demand and are used for their Garbage supply and fit. Town delivery jobs can still
request many of these, so review demand again after changing job or progression pools.
Fasteners only close small budget gaps, mostly on firearms priced under 3,000 RU.

Recipes stay fixed when a player travels; these bands describe where their supplies can be obtained.
Garbage stock is available to low tiers deliberately, so repairing an early firearm can require a visit there.

| Weapon tier | Ingredient access policy |
| --- | --- |
| 1–2 | Garbage regular stock, plus Swamps `worldspawn_1` entries with weight at least 50 |
| 3 | Adds Garbage rare stock, including precision tools, drills and weapon mechanisms |
| 4 | Adds regular Waystation `worldspawn_3`; expensive rebuilds may ask for tool boxes |
| 5 | Adds Waystation `worldspawn_4` |
| 6–7 | Adds Pripyat; each barrel needs a Pripyat-sourced programmer, controller or precision gyroscope |

The standalone spec checks ingredient access against live pool definitions, rejects the four gun care
items and keeps the Garbage share of ingredient value between 45% and 75%. The map/pool assignments come
from the FTS presets and the [availability audit](../../../../docs/npc-overhaul/delivery-balance.md);
live saved spawns can differ.

## Authority, delivery and persistence

`sh_service.lua` computes offers and descriptions on both realms. `sv_transactions.lua` revalidates
the character, exact weapon, provider, access, distance, quote expiry, current condition, money and
inputs on confirmation. Server action/quote cooldowns are 0.5 seconds. A quote is consumed on its
first confirmation attempt. Missing ingredients and failed removals do not charge commission or grant
output; already removed ingredients are returned through the same acknowledged delivery queue.
Partial stacks are restored immediately on failure. Queues are bounded to 64 entries; transactions
with more ingredient stacks require combining stacks first.
In-flight item inserts are separately bounded to 128 across the server; excess claims remain stored.

Commission charging uses `ix.progression.ChargeService`, shared with ordinary progression services,
so credit spending and discount calculations retain one owner. Workshop state is new character data
under `weaponWorkshop`, containing a serial and pending item/data/token entries. No migration or reset
of existing character, weapon, loot or valuable state is required.

`sv_delivery.lua` saves fixed rewards before attempting insertion. A reserved slot from inventory
`Add` is not treated as a delivered item: `InventoryItemAdded` acknowledges the insert, including
bag inventories without an owner. Each insert carries `weaponWorkshopDelivery` for reconnect
reconciliation. Items stay locked until the acknowledgement is saved. Delayed delivery never inserts
into the player's newly selected character, and retries do not reroll salvage or charge again.
If a database callback never arrives, that in-flight claim stays locked rather than issuing another
copy. Investigate database errors before restarting; reconnect scans already inserted receipts.
If an old insert races a newly restored character object, its token stays in flight until inventory
restoration includes that row; it cannot start a duplicate insertion in the interim.

Helix item deletion, item data and character saving remain separate database operations. This is
not an ACID transaction across a process crash or database outage between input removal and reward
save. Do not claim crash-atomic exchanges; deployment backups and database recovery remain necessary.

## Verification

Run from the repository root:

```sh
luatex --luaonly tests/weapon_workshop_spec.lua
luatex --luaonly tests/progression_services_spec.lua
luatex --luaonly tests/dialogue_order_spec.lua
luatex --luaonly tests/town_dialogue_menus_spec.lua
luatex --luaonly tests/town_vendor_buying_spec.lua
luatex --luaonly tests/vendor_stock_spec.lua
```

The workshop spec covers every catalogue entry and recipe budget, condition probabilities, component
visibility/compatibility, credits, full inventories, failed consumption/refunds, duplicate confirmation,
stale quotes, character changes, asynchronous acknowledgement, reconnect reconciliation, stack limits,
merge ownership/failed removal, quantity-aware weight/value, regional ingredient access and vendor direction.
These are standalone mocks. Multiplayer QA still needs both providers, real includes/item discovery,
model rendering, dialog navigation, two-client transfers, equipped SWEP synchronization, real SQL
callbacks and reconnects with pending items. No first-time setup or save reset is part of validation.
For stacks, also check drag-combining across owned bags, full targets, partial remainders and the
quantity counter. Verify component sales at an existing town vendor and that no component appears
for purchase after selling one.
