ITEM.name = "SIG SG550 Tactical"
ITEM.description = "SIG SG550 Tactical, chambered for 5.56x45MM."
ITEM.longdesc = "Renowned for its high production quality and good performance, the SG 550 is often referred to as the finest 5.56 mm rifle ever made. It has a side-folding skeletonised buttstock and a lightweight aluminium bipod that folds into grooves in the lower handguard."
ITEM.category = "ZONA Weapons (5.56x45mm)"

ITEM.model = "models/cotz/zona/sig550_tac_siber/w_sig550_tac_siber.mdl"

ITEM.price = 24900
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 4.1
ITEM.bulletweight = 0.01133

ITEM.class = "cw_cotz_zona_sig550_tac_siber"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(0.67055, -205.15329, -0.35411),
	ang = Angle(0, 90, 0),
	fov = 10.575,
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
						["Model"] = "models/cotz/zona/sig550_tac_siber/w_sig550_tac_siber.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(5.439, -4.029, -4.309),
						["UniqueID"] = "3655028324",
						["Bone"] = "spine 2",
						["Name"] = "sig550_tac_siber",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2920728090",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_sig550_tac_siber@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1605401720",
	},
},
}
