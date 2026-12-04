# Anomaly CW2.0 inventory weapons

The 82 standalone `anomaly_<id>` firearm and launcher items are in
[`archive/items/anomaly/`](../archive/items/anomaly/). The SWEPs are in
[`archive/weapons/anomaly/`](../archive/weapons/anomaly/). The items equip the pack's VM-recoil SWEPs
and use its world models and inventory cameras. Restored guns use the models, sounds and materials in
`cotz_general` and `cotz_wepmats`, alongside the attachment and projectile entities in this repository.

## Balance

Each firearm is balanced against its closest CotZ counterpart by calibre and role, for example the
USAS-12 against the Saiga-12 and the PB against the Makarov:

- Wear follows the counterpart's action type: magazine-fed semi-automatic and automatic guns use
  `WearDamage = 0.05`, `DurabilityDamage = 0.005` and `WearEffect = 0.007`; manual actions use
  0.33, 0.01 and 0.005; handguns use 0.14, 0.01 and 0.05. `FireMoveMod`, `SpeedDec` and hold types also
  follow the counterpart.
- Spread, recoil and movement penalties match the counterpart. Damage, magazine size, fire modes and
  automatic fire rates keep the pack's distinctions, such as the USAS-12's 20-round automatic drum.
  Semi-automatic handguns and marksman rifles use their counterpart's fire delay; bolt and pump actions
  keep the delay of their firing animation.
- Prices start from the counterpart's price, with a small premium for a larger magazine, integral
  suppressor or optic, or a custom variant. `bulletweight` equals the per-round weight of the calibre's
  standard ammunition item.
- The Gauss rifle, RPG-7, M79 and RG-6 have no counterpart; only their wear follows the policy above.

Anomaly firearms use the same inventory attachments as other CW 2.0 firearms. The shared attachment
profiles select optics by family and mount and allow at most one compatible detachable suppressor.
Pistols use red dots, and revolvers can also take the Schmidt ShortDot. Fixed optics remain part of
their weapons. Pack-only customization entries are excluded from the regular Anomaly SWEP slots.
No `cw_anomaly_*` firearm offers a pack attachment: a pack base SWEP uses its `_vmrecoil` profile, and one
without a profile takes no attachments. `cotz_general` therefore ships only the attachment models that can
still be drawn; the `VElements` entries for the others remain in the weapon files and stay inactive.
Install and detach hardware through the inventory. Saved attachments that are no longer compatible
can be removed with **Detach**.

The Kar98k, G43, RPG-7 and Gauss rifle have no equivalent CotZ pack ammunition. The M79 and RG-6 have
no CotZ inventory ammunition supply.

Helix skips saved instances whose item definitions are missing, including the 307 previously removed
debug items and the archived `anomaly_<id>` firearms. Existing rows can be recovered by restoring their
definitions before loading the affected inventory.

Run `tests/run.sh anomaly_inventory weapon_world_attachments anomaly_reskin` for the catalogue,
installation and reskin checks.
