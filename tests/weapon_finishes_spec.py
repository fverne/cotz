"""Run from the repository root: python3 tests/weapon_finishes_spec.py

Checks lua/cotz/weapon_finishes.lua: every entry names an item whose class matches, every finish is a saved
finish ID that the firearm migration records as cotzFinish, and every skin index exists in the gun's installed view or
world model. The model check is skipped when the content addons are not installed.
"""

import re
import struct
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
ADDONS = ROOT.parent
REGISTRY = ROOT / "lua" / "cotz" / "weapon_finishes.lua"
MIGRATION = ROOT / "gamemodes" / "ix_cotz" / "schema" / "libs" / "sh_firearm_migration.lua"
ITEMS = ROOT / "gamemodes" / "ix_cotz" / "schema" / "items"
VARIANTS = ROOT / "lua" / "cotz_gamma" / "model_variants.lua"
CONTENT = [*ADDONS.glob("cotz_gamma_*_models"), ADDONS / "cotz_zona_weapons"]


def registry():
    entries = {}
    for item, body in re.findall(r'^\t\["(\w+)"\] = \{\n(.*?)^\t\},', REGISTRY.read_text(), re.M | re.S):
        for finish, fields in re.findall(r'\["(\w+)"\] = \{([^}]*)\}', body):
            entries[item, finish] = {
                "class": re.search(r'class = "(\w+)"', fields)[1],
                **{kind: int(value) for kind, value in re.findall(r"\b(view|world) = (\d+)", fields)},
            }
    return entries


def saved_finishes():
    block = re.search(r"^local FINISHES = \{\n(.*?)^\}", MIGRATION.read_text(), re.M | re.S)[1]
    return set(re.findall(r"^\t(\w+) = true,", block, re.M))


def item_class(item):
    path = next(ITEMS.rglob(f"sh_{item}.lua"), None)
    match = path and re.search(r'^ITEM\.class = "(\w+)"', path.read_text(encoding="utf-8-sig"), re.M)
    return match and match[1]


def model_paths(cls):
    source = (ROOT / "lua" / "weapons" / cls / "shared.lua").read_text(encoding="utf-8-sig")
    slug = re.search(r'^\tslug = "(\w+)"', source, re.M)[1]
    if re.search(r'^\tpack = "zona"', source, re.M):
        return {kind: f"models/cotz/zona/{slug}/{prefix}_{slug}.mdl"
                for kind, prefix in (("view", "c"), ("world", "w"))}
    entry = re.search(rf"^\t\t{slug} = \{{\n(.*?)^\t\t\}},", VARIANTS.read_text(), re.M | re.S)
    paths = {}
    for kind, prefix in (("view", "c"), ("world", "w")):
        override = entry and re.search(rf'^\s*{kind} = "([^"]+)"', entry[1], re.M)
        paths[kind] = override[1] if override else f"models/cotz/gamma/{kind}/{prefix}_{slug}.mdl"
    return paths


def skin_families(relative):
    model = next((root / relative for root in CONTENT if (root / relative).is_file()), None)
    if model is None:
        return None
    return struct.unpack_from("<i", model.read_bytes(), 224)[0]


class WeaponFinishesSpec(unittest.TestCase):
    def test_entries_match_items_and_saved_finishes(self):
        finishes = saved_finishes()
        for (item, finish), fields in registry().items():
            with self.subTest(item=item, finish=finish):
                self.assertEqual(item_class(item), fields["class"])
                self.assertIn(finish, finishes)
                self.assertTrue("view" in fields or "world" in fields)

    def test_skins_exist_in_installed_models(self):
        if not any(root.is_dir() for root in CONTENT):
            self.skipTest("content addons are not installed")
        for (item, finish), fields in registry().items():
            paths = model_paths(fields["class"])
            for kind in ("view", "world"):
                if kind not in fields:
                    continue
                with self.subTest(item=item, finish=finish, kind=kind):
                    families = skin_families(paths[kind])
                    self.assertIsNotNone(families, paths[kind])
                    self.assertLess(fields[kind], families)


if __name__ == "__main__":
    unittest.main()
