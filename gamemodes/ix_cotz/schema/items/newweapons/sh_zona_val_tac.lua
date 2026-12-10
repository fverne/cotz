ITEM.name = "AS Val Tactic"
ITEM.description = "AS Val Tactic, chambered for 9x39MM."
ITEM.longdesc = "The AS Val is widely used by Russian Army recon units, as well as by MVD (Internal Affairs Ministry) and FSB (Federal Security Bureau) Special Forces. The AS-VAL is a gas operated, integrally suppressed weapon. The receiver is machined from steel forging for improved strength. It has a standard side-mounted rail for optical, night vision or red dot scopes but has no provision for mounting a bayonet or a grenade launcher. The integral suppressor could be easily detached for maintenance, repair, or compact storage, but the rifle should not be fired with the suppressor removed due to safety and reliability issues."
ITEM.category = "ZONA Weapons (9x39mm)"

ITEM.model = "models/cotz/zona/val_tac/w_val_tac.mdl"

ITEM.price = 45000
ITEM.width = 5
ITEM.height = 1
ITEM.unloadedweight = 2.5
ITEM.bulletweight = 0.02467

ITEM.class = "cw_cotz_zona_val_tac"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(7.80585, -204.79446, -1.32614),
	ang = Angle(0, 90, 0),
	fov = 9.877,
}

ITEM.pacData = {
[1] = {
	["children"] = {
		[1] = {
			["children"] = {
				[1] = {
					["children"] = {
					},
					["self"] = {
						["Angles"] = Angle(6.327, -179.251, -178.795),
						["Model"] = "models/cotz/zona/val_tac/w_val_tac.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(12.736, -4.331, -5.332),
						["UniqueID"] = "4441585338",
						["Bone"] = "spine 2",
						["Name"] = "val_tac",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1555291844",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_val_tac@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3004310694",
	},
},
}
