"""Run the firearm ID migration against a real SQLite table."""

import json
import re
import sqlite3
import subprocess
import tempfile
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
MIGRATION = "gamemodes/ix_cotz/schema/libs/sh_firearm_migration.lua"
ITEMS = ROOT / "gamemodes/ix_cotz/schema/items/newweapons"
COMPONENTS = ROOT / "gamemodes/ix_cotz/plugins/weaponservice/items/weaponcomponents"
AMMO = ITEMS.with_name("newammo")
MELEE = ITEMS.with_name("miscweapons")

PRINTER = """
SERVER = true
ix, Schema = {}, {}
include = function(path) return dofile("lua/" .. path) end
ix.data = {Get = function() end, Set = function() end}
mysql = {module = arg[1], RawQuery = function(_, query, callback) if not callback then print(query) end end}
sql = {TableExists = function() return arg[2] == "existing" end}
SortedPairs = pairs
dofile("%s")
Schema:DatabaseConnected()
""" % MIGRATION


def migration_sql(adapter, database="existing"):
    with tempfile.TemporaryDirectory() as directory:
        script = Path(directory) / "firearm_migration.lua"
        script.write_text(PRINTER)
        output = subprocess.run(
            ["luatex", "--luaonly", str(script), adapter, database],
            cwd=ROOT, capture_output=True, text=True, check=True,
        ).stdout

    return output.strip()


class FirearmMigrationSpec(unittest.TestCase):
    def test_replacements_use_selected_classes_for_equipment_and_pac(self):
        replacements = {
            "uzi_micro": "zona_uzi_micro", "uzi_mini": "gamma_uzi_mini", "udp9": "gamma_udp9",
            "sks": "gamma_sks_b", "grizzly": "gamma_colt1911_camo",
            "awsm": "gamma_l96a1m", "mac10": "gamma_mac10", "toz106": "zona_toz106",
        }
        for item, donor in replacements.items():
            source = (ITEMS / f"sh_{item}.lua").read_text()
            weapon_class = "cw_cotz_" + donor
            self.assertIn(f'ITEM.class = "{weapon_class}"', source)
            self.assertIn(f'["Arguments"] = "{weapon_class}@@0"', source)

        migration = (ROOT / MIGRATION).read_text().split("local CATALOGUE_RENAMES")[0]
        for item in set(re.findall(r'^\s*\w+ = "(\w+)",$', migration, re.M)):
            if item in {"sks_545", "saiga12"}:
                continue
            path = ITEMS / f"sh_{item}.lua"
            if not path.exists():
                continue
            source = path.read_text()
            match = re.search(r'ITEM\.class\s*=\s*"([^"]+)"', source)
            if not match:
                continue
            weapon_class = match[1]
            if item == "taurusragingbull" and weapon_class == "cw_deagle44":
                # This .44 Magnum variant shares the donor's model and keeps its own SWEP.
                self.assertIn('["Arguments"] = "cw_deagle44@@0"', source)
                continue
            weapon = ROOT / "lua/weapons" / weapon_class / "shared.lua"
            if weapon.exists() and re.search(r'include\("weapons/cw_cotz_gamma_\w+/shared.lua"\)',
                                              weapon.read_text()):
                self.fail(f"{item} still uses the GAMMA wrapper {weapon_class}")
            if weapon_class.startswith("cw_cotz_gamma_"):
                self.assertIn(f'["Arguments"] = "{weapon_class}@@0"', source, item)

    def test_existing_item_rows_keep_their_state(self):
        definitions = (ROOT / MIGRATION).read_text()
        table_names = re.findall(r"\w+", re.search(r"local RENAME_TABLES = \{([^}]+)}", definitions)[1])
        tables = "\n".join(re.search(rf"local {name} = \{{\n(.*?)\n}}", definitions, re.S)[1]
                           for name in table_names)
        renames = [
            (bare or quoted, new)
            for bare, quoted, new in re.findall(r'^\t(?:(\w+)|\["(\w+)"\]) = "(\w+)",$', tables, re.M)
        ]
        self.assertIn(("fort12", "fort17"), renames)
        self.assertIn(("glock17_bruder", "glock17"), renames)
        self.assertIn(("glock18", "glock19"), renames)
        self.assertIn(("glock19_hornet", "glock19"), renames)
        self.assertIn(("gamma_pm_bas", "makarov"), renames)
        self.assertIn(("gamma_pm_9x19", "gamma_pm_custom_9x19"), renames)
        self.assertIn(("gamma_ak12_custom_556x45", "gamma_ak12_m1_556x45"), renames)
        for prefix in ("", "weapon_barrel_", "weapon_receiver_"):
            self.assertIn((prefix + "deagle44", prefix + "taurusragingbull"), renames)
        for former in ("lax410", "lax410s", "mts255_3", "mts255_4"):
            self.assertIn((former, "mts255"), renames)
        source_ids = {old for old, _ in renames}
        self.assertEqual(len(source_ids), len(renames))
        self.assertTrue(source_ids.isdisjoint(new for _, new in renames))
        narrower = re.search(r"local SMALLER_MAGAZINES = \{(.*?)\n}", definitions, re.S)[1]
        smaller_magazines = set(re.findall(r"^\s*(\w+) = true,$", narrower, re.M))
        finishes = set(re.findall(r"^\s*(\w+) = true,$",
                                  re.search(r"local FINISHES = \{(.*?)\n}", definitions, re.S)[1], re.M))
        self.assertTrue(smaller_magazines <= source_ids)
        converted = definitions.split("local CONVERTED_AMMO")[1].split("}")[0]
        converted_ammo = dict(re.findall(r'^\t(\w+) = "([^"]+)",$', converted, re.M))
        self.assertEqual(converted_ammo, {"ruger1022": ".22LR", "tkpd": "9.3x64MM"})
        self.assertTrue(set(converted_ammo) <= source_ids)

        data = '{"ammo":9,"equip":true,"durability":41,"attachments":["md_rmr"]}'
        legacy_sight_data = data.replace("md_rmr", "md_eotech")
        input_ids = [old for old, _ in renames] + ["ppsh", "weapon_barrel_fort12", "fort17"]
        expected = [new for _, new in renames] + input_ids[-3:]
        with sqlite3.connect(":memory:") as database:
            database.execute("CREATE TABLE ix_items (item_id INTEGER PRIMARY KEY, unique_id TEXT, "
                             "inventory_id INTEGER, character_id INTEGER, x INTEGER, data TEXT)")
            originals = [
                (index, ident, 5, 7, 2, legacy_sight_data if ident == "gamma_ak5c_isg" else data)
                for index, ident in enumerate(input_ids)
            ]
            database.executemany("INSERT INTO ix_items VALUES (?, ?, ?, ?, ?, ?)", originals)
            query = migration_sql("sqlite")
            for _ in range(2):
                database.execute(query)
                rows = database.execute("SELECT * FROM ix_items ORDER BY item_id").fetchall()
                self.assertEqual([row[:-1] for row in rows],
                                 [(index, ident, 5, 7, 2) for index, ident in enumerate(expected)])
                for row, original in zip(rows, input_ids):
                    saved = json.loads(data)
                    if original in smaller_magazines:
                        saved["limitStoredAmmo"] = True
                    if original in converted_ammo:
                        saved["convertedFromAmmo"] = converted_ammo[original]
                    if original in finishes:
                        saved["cotzFinish"] = original
                    if original == "gamma_ak5c_isg":
                        saved["attachments"] = ["md_eotech"]
                        saved["cotzLegacyWeaponID"] = original
                    self.assertEqual(json.loads(row[-1]), saved, original)

        for old, new in renames:
            if old.startswith("gamma_knife") or new.startswith("gamma_knife"):
                directory = MELEE
            elif new.startswith(("338lapua", "127x99")) or new == "20x70":
                directory = AMMO
            elif old.startswith("weapon_"):
                directory = COMPONENTS
            else:
                directory = ITEMS
            self.assertFalse((directory / f"sh_{old}.lua").exists(), old)
            self.assertTrue((directory / f"sh_{new}.lua").is_file(), new)

    def test_startup_for_fresh_sqlite_and_mysql(self):
        self.assertEqual(migration_sql("sqlite", "fresh"), "")
        query = migration_sql("mysqloo")
        self.assertIn("CONCAT(", query)
        self.assertLess(query.index("SET data = CASE"), query.index("unique_id = CASE"))


if __name__ == "__main__":
    unittest.main()
