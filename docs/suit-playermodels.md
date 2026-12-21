# Suit playermodels

Characters and worn suits use the Sector Four playermodels under `models/cotz/sectorfour/`, shipped in
the `cotz_playermodels` content addon (Workshop item `2290872628`). Each model is a single compiled
outfit with the shared ShtokerBox head and balaclava. The legacy `stalkerisaac` and `nasca` paths stay
registered in `schema/sh_schema.lua` for NPCs, props and characters that have not loaded since the change.

## Suit families

Each concrete suit declares its model (`ITEM.newModel`), factory finish (`ITEM.newSkin`), the finishes
Technut may apply (`ITEM.skincustom`) and any fixed bodygroups (`ITEM.bodyGroups`, by name).
Every suit offers every skin of its model, except where two families share a model.

| Suits | Model | Finishes | Fixed bodygroups |
|---|---|---|---|
| Anorak, Mail Jacket | `male_anorak` | 0–60 | Hood action (`Neck` 0/1) |
| Trenchcoat (all variants) | `male_trenchcoat` | 0–8 | Hood action (`Neck` 0/1) |
| Berill | `male_berill5m` | 0–12 | |
| Sky-1 (all variants) | `male_cs1b` | 0–4 | |
| Sky-2 | `male_cs2` | 0–6 | |
| Sky-3 | `male_cs1a` | 0–5 | |
| Sky-4 | `male_cs1` | 0–11 | |
| Sky-5 | `male_cs4` | 0–4 | |
| Expedition | `male_outfit_expedition` | 0–10 | |
| IO7a | `male_hawk` | 0–39 | |
| PS5-M | `male_psz9` | 0–64 | |
| Skat-9 | `male_stingray9` | `SKAT9_SKINS` | |
| Skat-10 | `male_stingray9` | `SKAT10_SKINS` | |
| Sunrise | `male_sunrise` | `SUNRISE_SKINS` | |
| Pathfinder | `male_sunrise` | `PATHFINDER_SKINS` | |
| Exoskeleton, Nosorog | `male_exoskeleton` | 0–36 | `Exoskeleton` 0 (frame shown) |
| Radsuit | `male_exoskeleton` | 0–36 | `Exoskeleton` 1 (frame hidden) |
| NBC | `male_nbc_lone` | 0–50 | `Head` 1, `Hood` 0, `Gasmask` 1 |
| SEVA | `male_seva` | 0–64 | `Head` 0 (sealed helmet) |
| SSP-99, SSP-99M | `male_ssp99` | 0–14 | `Head` 1, `Neck` 1 (sealed visor) |

The shared lists live in `schema/libs/sh_suitappearance.lua`. They split each shared model by the vest
painted into the skin texture, compared in the vest region of every texture through the mesh UV map:

- **Sector Four Sunrise:** Pathfinder suits get skin 41's plain-flap pouch vest (30–33, 37, 39, 41, 42,
  46–48). Sunrise suits get the remaining skins: the Sunrise vest (0–29), the ribbed-flap pouch vests
  (36, 38, 43–45) and the strap plate carriers (34, 35, 40).
- **Stingray-9:** Skat-9 gets skin 17's three-pouch vest (1–6, 10, 12, 14–17, 22, 28–30); Skat-10 gets
  skin 18's two-pouch vest (0, 7–9, 11, 13, 18–21, 23–27).

Factory finishes follow the faction named in each skin texture (`anorak_duty1`, `exo_monolith1`, ...).
Models without a matching faction finish use loner, military or renegade finishes. The ground models
(`ITEM.model`) and inventory icons are unchanged.

The exoskeleton frame toggle needs the rebuilt `male_exoskeleton.mdl` with its `Exoskeleton` bodygroup
(0 frame, 1 hidden). With an older build, the bodygroup is missing and Radsuits show the frame.
Exoskeleton suits no longer attach the PAC overlay; the frame is part of the model. The separate
`gear_exoskeletonframe` still uses its PAC overlay over other suits.

## Worn appearance

`ix.suitAppearance.ApplyWorn` (server) puts the suit's model, finish and bodygroups on its wearer. Equip,
loadout after every spawn or map transfer, Technut's paint confirmation and the `paint` item action all
use it, so a suit always loads on its current definition. A model change starts from the new model's
default bodygroups. The shared `ApplyBodygroups` also drives Technut's preview, so NBC, SEVA and SSP-99
suits keep their helmets, masks and hidden balaclava heads. Technut offers skins only for suits.
Anoraks and the sweater use bare hands on their player models. Other suits, including the Mail
Jacket, use gloves. The first-person hands follow the worn suit and finish, as described below.

The base **Lift Hood** action toggles the bodygroup named in `ITEM.hoodBodygroup`. Its state is not
saved; respawns lower the hood.

## First-person hands

Sector Four characters wear GAMMA's hands with every weapon: GAMMA guns, the older CW and melee weapons, tools
such as the physgun, and fists. Each suit finish wears the stock GAMMA hands whose sleeves are closest in colour
and pattern. Nothing is recoloured. `schema/libs/sv_gammahands.lua` holds the table. Bare Anoraks only use
bare-handed rigs, the Mail Jackets (same playermodel) use gloved ones, and the exoskeleton's `Exoskeleton`
bodygroup picks light or heavy frames. The sweater wears GAMMA's default sweater arms. Other playermodels keep
their own hands, and the sweater arms with GAMMA guns.

GAMMA viewmodels animate GAMMA's own hand rig; every other viewmodel animates the older c_arms rig. So each
hands model ships twice, with the same name, skins and materials:

- `models/cotz/gamma/hands_standard/`: the older rig. `PlayerSetHandsModel` and `RefreshHands` put this on the
  player's hands entity, so it is what every weapon draws unless a script replaces it.
- `models/cotz/gamma/hands/`: GAMMA's rig. The server sends its path in the player's `cotz/gamma/hands` network
  string and the skin in the `cotz/gamma/hands-skin` network int. While a GAMMA gun is drawn,
  `lua/weapons/cw_cotz_gamma_pm/cl_hands.lua` draws it on a client-only model bonemerged to the gun in place
  of the hands entity. The hands entity always keeps the server's model and skin. Swapping its model instead
  left the next standard viewmodel, such as the fists, with mangled arms. For the sweater and other
  playermodels the string is empty, and GAMMA guns use `pm_no_outfit.mdl`.

Hand rigs with the same mesh share one model, with each texture set as a skin (46 models, 102 rigs, plus the
sweater arms in `hands_standard`). All of them and their materials under `materials/models/cotz/gamma/hands/`
ship in `cotz_playermodels`. Only the GAMMA-rig `pm_no_outfit.mdl` ships with the guns, in `cotz_gamma_shared`,
because the GAMMA weapon installer expects it there. Servers and clients need the same content build.

The standard-rig models are the GAMMA meshes moved bone by bone onto the older skeleton. The per-bone
transforms were measured from the older Anomaly and THAP arms, which are the same meshes on that skeleton.
The table is generated, so do not edit it by hand. In `cotz_assets`, the task
`work/2026-12-01-gamma-suit-sleeve-match` matches and converts the GAMMA-rig models, and
`work/2026-12-01-gamma-hands-standard-rig` rebuilds them on the older rig and ships both; their `TASK.md` files
have the commands.

### Older fallback arms

Without the GAMMA hands content, the schema falls back to the earlier arms (`sv_suithands.lua` and
`sv_bakedhands.lua`): baked recolours of
[Garry's Mod THAP Rework 2.1](https://steamcommunity.com/sharedfiles/filedetails/?id=3130162394) sleeves in
`cotz_playermodels`, then THAP or [[Anomaly] Hands](https://steamcommunity.com/sharedfiles/filedetails/?id=2943525727)
donors, then the bundled CotZ hands. GAMMA guns never use these: their rig differs.

The baked arm textures are at most 512 pixels on the longest side. Each baked skin recolours the THAP sleeve
texture at up to 2048 pixels, then shrinks it, keeping the rig's normal map and shader. As of 2026-12-01 the
sleeve bake tool (`cotz_assets/packs/sectorfour_playermodels/tools/bake_suit_hands.py`) and its plan were not
found on disk or in the asset repository's history. The compiled content is unaffected.

## Saved data

- A paid finish saves `setSkin` together with `setSkinModel`, the model whose skin table it indexes.
  `ix.suitAppearance.GetSkin` uses it only while it matches `ITEM.newModel` and the suit's list.
  Finishes saved for the legacy models therefore show the new factory finish. They are not rewritten.
  A repaint at Technut (100 rubles) replaces them.
- `setSkinOverrideModel` (former model overrides) is cleared on the next paint and never read.
  Index-based `setBG` data from the legacy models is no longer applied.
- Suit conversions copy item data. A variant on the same model keeps its finish; any other model
  falls back to the factory finish.

`Schema:PrePlayerLoadedCharacter` calls `ix.suitAppearance.MigrateCharacter` before Helix applies the
saved appearance. Already migrated characters are left unchanged, so it runs safely on every load:

- A character not wearing a suit on the legacy Anorak moves to the new Anorak. The former creator skins
  keep their menu order on Loner finishes 0–23. Saved bodygroups, which index the old model, are cleared.
- For a worn suit, the character model becomes the suit's model with its saved bodygroups cleared.
  A legacy Anorak saved for after the suit comes off (`oldModel`/`oldSkin`) is converted the same way,
  and the suit's `origgroups` from the legacy model are removed.
- Other models, such as administrator-assigned ones, are untouched.

New Loners use the sweater as their base model and spawn wearing an Anorak. The server picks one
of the 35 Loner finishes (0–34) when it grants the item and saves that color on the Anorak.
Taking the Anorak off restores the sweater.

## Deployment and checks

Deploy the code to every map server together, after clients can download the current
`cotz_playermodels` Workshop content. No database reset or first-time setup is involved.

```sh
luatex --luaonly tests/suit_appearance_spec.lua
luatex --luaonly tests/gear_customization_spec.lua
luatex --luaonly tests/gear_menu_spec.lua
```

The spec covers every concrete definition against the compiled models' skin counts and bodygroups,
the vest families, character creation, the suit base actions and migration. It uses mocks.
In a multiplayer session, verify:

- A character created before the change, with and without a worn suit and with a legacy paint, then
  taking the suit off; reconnecting and transferring maps afterwards.
- Technut previews and paid finishes for each family, then re-equipping, respawning and reconnecting.
- NBC, SEVA and SSP-99 helmets and masks, the Radsuit without a frame and the exoskeletons with one.
- Lift Hood on Anoraks, Mail Jackets and Trenchcoats; high skin indices on Anorak, PSZ-9 and SEVA.
- Create a Loner, check their starter color through a reconnect, then remove the Anorak. Compare
  first-person and third-person gloves when swapping between the sweater, Anorak and other suits.
- Weapon holds, ragdolls and helmet/gear clipping with worn PAC headgear and backpacks.
- First-person hands with a GAMMA gun, an older rifle, a pistol, a bolt-action, an NMRiH melee, binoculars, a
  detector, fists, the physgun, gravity gun and toolgun: grip, finger placement, forearm twist and no doubled
  arms. Repeat with a bare Anorak, the sweater, a SEVA and both exoskeleton frames.
- Switching between a GAMMA gun and an older weapon, including after a repaint made while holding either.
