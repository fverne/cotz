"""Verify both reload cases for the item-backed firearm catalogue."""

import re
import subprocess
import sys
import unittest
from functools import lru_cache
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
ITEMS = ROOT / "gamemodes/ix_cotz/schema/items/newweapons"
WEAPONS = ROOT / "lua/weapons"
sys.path.insert(0, str(ROOT / "docs/anomaly"))

from reskin_weapons import WEAPON_MAP, mask, statements  # noqa: E402


def uses_legacy_model(weapon_class, definition):
    return weapon_class in WEAPON_MAP and not definition["ViewModel"].strip('"').startswith("models/flaymi/anomaly/")


@lru_cache(maxsize=None)
def weapon_source(weapon_class):
    source = WEAPONS / f"{weapon_class}.lua"
    if not source.is_file():
        source = WEAPONS / weapon_class / "shared.lua"

    return mask(source.read_text())


@lru_cache(maxsize=None)
def template_backed(weapon_class):
    if weapon_class == "cw_base":
        return False
    code = weapon_source(weapon_class)
    if re.search(r'include\("(?:cotz_weapons/firearm|cotz_gamma/(?:smg|conversion))\.lua"\)', code):
        return True
    parent = re.search(r'include\("weapons/([^/"]+)/shared\.lua"\)|\bSWEP\.Base\s*=\s*"([^"]+)"', code)
    return bool(parent and template_backed(parent[1] or parent[2]))


@lru_cache(maxsize=None)
def legacy_reload_definition(weapon_class):
    if weapon_class == "cw_base":
        return {"ReloadSpeed": "1"}

    code = weapon_source(weapon_class)
    fields = {name: code[start:end].split("=", 1)[1].strip() for name, start, end in statements(code)}
    parent = fields["Base"].strip('"')
    return {**legacy_reload_definition(parent), **fields}


class WeaponReloadCatalogueSpec(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.items = {}
        for item in sorted(ITEMS.glob("sh_*.lua")):
            match = re.search(r'\bITEM\.class\s*=\s*"([^"]+)"', mask(item.read_text()))
            if not match:
                raise ValueError(f"{item}: missing weapon class")
            cls.items[item.stem] = match[1]
        classes = sorted({name for name in cls.items.values() if template_backed(name)})
        result = subprocess.run(
            ["luatex", "--luaonly", "tests/helpers/reload_definitions.lua", *classes],
            cwd=ROOT, capture_output=True, text=True, check=False,
        )
        if result.returncode:
            raise RuntimeError(result.stdout + result.stderr)
        cls.definitions = {name: {} for name in classes}
        for row in result.stdout.splitlines():
            name, field, value = row.split("\t", 2)
            cls.definitions[name][field] = value

    def test_mp5a3_has_distinct_loaded_and_empty_reloads(self):
        source = self.definitions[self.items["sh_mp5a3"]]
        self.assertRegex(source["Animations"], r'\["reload"\]\s*=\s*"reload"')
        self.assertRegex(source["Animations"], r'\["reload_empty"\]\s*=\s*"reload_empty"')
        self.assertNotEqual(source["reload_cue"], source["reload_empty_cue"])
        self.assertGreater(float(source["ReloadHalt_Empty"]), float(source["ReloadHalt"]))

    def test_reload_sequences_and_timings_for_inventory_firearms(self):
        self.assertTrue(self.items)
        for item, weapon_class in self.items.items():
            with self.subTest(item=item):
                definition = self.definitions.get(weapon_class)
                if definition is None:
                    definition = legacy_reload_definition(weapon_class)
                animations = {
                    indexed or bare: sequence
                    for indexed, bare, sequence in re.findall(
                        r'(?:\["(\w+)"\]|\b(\w+))\s*=\s*"([^"]+)"',
                        definition["Animations"],
                    )
                }

                timings = ["ReloadSpeed"]
                if definition.get("ShotgunReload") == "true":
                    self.assertTrue({"reload_start", "insert", "reload_end"} <= animations.keys())
                    timings += ["ReloadStartTime", "InsertShellTime", "ReloadFinishWait"]
                    if "reload_start_empty" in animations:
                        timings.append("ReloadStartTime_Empty")
                    if "reload_end_empty" in animations:
                        timings.append("ReloadFinishWait_Empty")
                else:
                    self.assertIn("reload", animations)
                    timings += ["ReloadTime", "ReloadTime_Empty", "ReloadHalt", "ReloadHalt_Empty"]
                    same_sequence = animations.get("reload_empty", animations["reload"]) == animations["reload"]
                    if same_sequence and not uses_legacy_model(weapon_class, definition):
                        for field in ("ReloadTime", "ReloadHalt"):
                            self.assertEqual(float(definition[field]), float(definition[field + "_Empty"]))

                for field in timings:
                    self.assertGreater(float(definition[field]), 0, field)


if __name__ == "__main__":
    unittest.main()
