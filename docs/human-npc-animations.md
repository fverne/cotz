# Human NPC extra animations

The human NPCs (`cotz_human_base`, Anomaly STALKER rig in the `cotz_humannpc` content pack) have a second
animation library for flinches and idle poses:
`models/flaymi/anomaly/shared_anims/cotz_extra_anims.mdl`. Its 89 sequences are retargeted to the STALKER
skeleton from the two libraries that the Workshop *Legends* pack's `models/legends/zvezd.mdl` includes:

- `models/combine_soldier_anims.mdl` as replaced by the Workshop *Animation Library* (1470158687). COTZ's
  `cotz_projectstalker` ships the same replacement. It adds S.T.A.L.K.E.R. idles and sitting animations to
  the HL2 Combine soldier set.
- Garry's Mod's `models/m_anm.mdl`, the player animations.

## Loading

Each NPC model includes one shared library, `shared_anims/anims_*.mdl`, and each of those 21 libraries now
also includes `cotz_extra_anims.mdl`. Every model in `ENT.FactionModels` therefore has the sequences, and no
NPC model changed. An included sequence never replaces a sequence that the model or its shared library already
has, and every ported name starts with `cotz_`.

None of the ported sequences has an activity. `TranslateActivity` and the engine's own flinch handling
(`ACT_GESTURE_FLINCH_*`, `ACT_BIG_FLINCH`) select sequences by activity and never pick them. A sequence plays
only when code looks it up by name, as [flinching](#flinching) does:

```lua
local sequence = self:LookupSequence("cotz_flinchheadgest")
if sequence >= 0 then
	self:AddGestureSequence(sequence, true)
end
```

The asset source, retargeting scripts, and the list of ported sequences are in the companion asset repository
under `packs/humannpc_anims/` and `work/2026-12-11-humannpc-legends-anims/`. Add a sequence to the pack's
`manifest.json`, then rebuild and reinstall it there. The asset task notes cover installation and the
`tools/attach_npc_anims.py` step that links the library into the 21 shared libraries.

## Flinching

`cotz_human_base` uses the eleven m_anm flinch gestures. Each hit that does not kill the NPC has an
`ENT.FlinchChance` chance (0.25 by default) of a flinch. A definition can override the chance, and 0 disables
flinching. The gesture depends on the hit:

| Hit | Gestures |
| --- | --- |
| Explosion (`DMG_BLAST`) | `cotz_flinch_phys_01`, `_02` |
| Attacker within 60° of straight behind | `cotz_flinch_back_01` |
| Head or neck | `cotz_flinch_head_01`, `_02` |
| Stomach (pelvis hitbox) | `cotz_flinch_stomach_01`, `_02` |
| Left arm, right arm | `cotz_flinch_shoulder_l`, `cotz_flinch_shoulder_r` |
| Chest, legs, and damage without a hit group | `cotz_flinch_01`, `_02` |

Only bullets report a hit group. A `ScaleNPCDamage` hook records it on the NPC in the same tick, before the damage
reaches `OnTakeDamage`.

A flinch stuns the NPC for the length of the gesture, 0.3–1 s. The NPC stops moving and loses its schedule,
its reload, and a melee swing in progress. It holds the idle pose under the gesture. `Think` and `SelectSchedule`
do nothing until the gesture ends. The NPC sets `PlayingAnimation` while it flinches, so the combat controller
neither schedules nor retargets it. It cannot flinch again during the gesture or for 1 s after it. An
interrupted reload starts again after the stun. A model without the library cannot play a flinch, so it is
never stunned.

## Sequences

Gestures are additive layers: play them with `AddGestureSequence` over the current movement or idle sequence.
Full-body sequences replace the pose: play them with `ResetSequence` or a scripted schedule. The engine
activity that the source sequence used is listed as a hint for where each one belongs.

### Flinch gestures (additive)

| Sequence | Frames, fps | Source activity |
| --- | --- | --- |
| `cotz_flinch_gesture` | 17, 60 | ACT_GESTURE_SMALL_FLINCH |
| `cotz_flinchheadgest` | 17, 35 | ACT_GESTURE_FLINCH_HEAD |
| `cotz_flinchgutgest` | 17, 35 | ACT_GESTURE_FLINCH_STOMACH |
| `cotz_flinchlarmgest` | 17, 35 | ACT_GESTURE_FLINCH_LEFTARM |
| `cotz_flinchrarmgest` | 17, 35 | ACT_GESTURE_FLINCH_RIGHTARM |
| `cotz_flinch_01`, `cotz_flinch_02` | 9 and 11, 30 | ACT_FLINCH |
| `cotz_flinch_back_01` | 16, 30 | ACT_FLINCH_BACK |
| `cotz_flinch_head_01`, `cotz_flinch_head_02` | 16, 30 | ACT_FLINCH_HEAD |
| `cotz_flinch_phys_01`, `cotz_flinch_phys_02` | 29, 30 | ACT_FLINCH_PHYSICS |
| `cotz_flinch_shoulder_l`, `cotz_flinch_shoulder_r` | 19, 30 | ACT_FLINCH_SHOULDER_LEFT/RIGHT |
| `cotz_flinch_stomach_01`, `cotz_flinch_stomach_02` | 19, 30 | ACT_FLINCH_STOMACH |

### Full-body flinches

| Sequence | Frames, fps | Source activity |
| --- | --- | --- |
| `cotz_flinchhead`, `cotz_flinchchest`, `cotz_flinchleft`, `cotz_flinchbig`, `cotz_flinchsmall` | 19, 35 | ACT_FLINCH_HEAD/CHEST/LEFTARM, ACT_BIG_FLINCH, ACT_SMALL_FLINCH |
| `cotz_flinchgut`, `cotz_flinchright` | 23, 35 | ACT_FLINCH_STOMACH, ACT_FLINCH_RIGHTARM |
| `cotz_physflinch1`, `cotz_physflinch2` | 29, 30 | ACT_FLINCH_PHYSICS |

These are rifle-stance flinches: the hands keep the Combine soldier's two-handed grip.

### S.T.A.L.K.E.R. sitting and idles (Animation Library)

All of these loop, except the first sequence of each wounded set.

| Sequence | Notes |
| --- | --- |
| `cotz_sidit`, `cotz_sidit2`, `cotz_sidit3` | Seated on a chair or crate: pelvis about 20 units up. 7–8 s each. |
| `cotz_new_sidit`, `_2`, `_3`, `_4` | Seated on the ground: short loops. |
| `cotz_sit_sleep_1` | Asleep while sitting. |
| `cotz_gitar` | Playing the guitar on the ground. A guitar prop is not included. |
| `cotz_trader_idle`, `cotz_trader_idle2` | Trader idles. 12 s each. |
| `cotz_idle_lider`, `cotz_idle_propoved` | Leader and preacher idles. |
| `cotz_hello_idle` | Greeting. |
| `cotz_trans_idle1` to `3`, `cotz_bandit_idle1`, `2`, `cotz_bandit2_idle1` to `3` | Standing idle variations. |
| `cotz_ranen_idle1` to `3`, `cotz_ranen2_idle1` to `3`, `cotz_ranen3_idle1` to `3` | Wounded sets. `_idle1` is a one-shot collapse to the ground, `_idle2` a short hold, and `_idle3` a longer loop. |
| `cotz_sniper_idle`, `cotz_strelok_attack` | Sniper idle and a short attack loop. |

Seated sequences place the pelvis on the seat height they were authored for, so an NPC using them must stand
at the right spot. The animations have no collision or seat logic.

### Poses, idles, and signals

| Sequence | Notes |
| --- | --- |
| `cotz_sit` | Looping seated pose with the pelvis at the origin, as in a vehicle seat. |
| `cotz_sit_zen` | Cross-legged on the ground. |
| `cotz_pose_standing_01` to `_04`, `cotz_pose_ducking_01` | Garry's Mod showoff poses (`pose_ducking_02` already exists as a STALKER sequence). |
| `cotz_idle_all_cower`, `cotz_idle_all_scared` | Looping cower and scared idles. |
| `cotz_seq_cower`, `cotz_cower` | One-shot cower reactions. |
| `cotz_binoculars_idle` | Looping binocular scan. |
| `cotz_crouchidle_ab`, `cotz_leanwall_*_idle` | Single-frame crouch and wall-lean holds: `right`, `corner_right`, `left`, `left_b`, `crouchleft_a` to `_d`. |
| `cotz_console_type_entry`, `_loop`, `_exit` | Typing at a console. |
| `cotz_signal_advance`, `_forward`, `_group`, `_halt`, `_left`, `_right`, `_takecover` | Squad hand signals. |

The source sequences' IK rules, autolayers (the m_anm breathing layer), and wall-lean exit moves were not
ported.

## In-game checks

The library has passed offline checks only: retargeted poses rendered against the donors, and a decode
round trip of the compiled model. Check the following in multiplayer before you build on it:

- Each sequence plays on a bandit, a mercenary, a soldier, and a zombified model, including a model without eye
  bones.
- Gesture flinches look right while the NPC runs, aims, or stands still.
- Shots to the head, stomach, each arm, and the back, and an explosion, play the matching flinch. The NPC
  stops, does not shoot or swing until the flinch ends, and then resumes its fight. A flinching NPC on a
  pursuit resumes the pursuit.
- Blending between a STALKER sequence and a ported one does not pop or twist the body.
- The hands and the thumbs face the right way. The left hand's orientation was calibrated from finger
  geometry and differs from the rig's `ValveBiped.Bip01_L_Hand` helper.
