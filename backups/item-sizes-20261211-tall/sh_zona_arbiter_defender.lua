ITEM.name = "Defender"
ITEM.description = "Defender, chambered for 12 Gauge."
ITEM.longdesc = "The Arbiter Defender is a formidable pump-action shotgun renowned for its reliability and power. Featuring a magazine-fed system, it delivers swift and precise 12-gauge firepower, making it a favored choice for law enforcement and home defense. Its rugged design ensures durability in demanding situations, while its ergonomic grip and adjustable stock provide comfort and control. With a reputation for unmatched performance, the Arbiter Defender stands as a symbol of unwavering protection."
ITEM.category = "ZONA Weapons (12 Gauge)"

ITEM.model = "models/cotz/zona/arbiter_defender/w_arbiter_defender.mdl"

ITEM.price = 10200
ITEM.width = 6
ITEM.height = 1
ITEM.unloadedweight = 3
ITEM.bulletweight = 0.045

ITEM.class = "cw_cotz_zona_arbiter_defender"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(2.98222, -203.80889, -2.14268),
	ang = Angle(0, 90, 0),
	fov = 18.372,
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
						["Model"] = "models/cotz/zona/arbiter_defender/w_arbiter_defender.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(8.043, -5.395, -6.655),
						["UniqueID"] = "2082601240",
						["Bone"] = "spine 2",
						["Name"] = "arbiter_defender",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3898024294",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_arbiter_defender@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "5208072964",
	},
},
}
