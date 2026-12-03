ITEM.name = "FN P90 (P90GAMMA)"
ITEM.description = "FN P90 (P90GAMMA), chambered for 5.7x28mm."
ITEM.longdesc = "The FN P90 is the sister gun to the FN FiveSeven pistol, developed alongside it and its special cartridge, the 5.7x28mm.\nIntending to replace the classic 9x19mm pistol round, it hasn't quite worked out yet, making this a niche weapon.\nThe weapon is rare and so is its ammo."
ITEM.category = "GAMMA Weapons (5.7x28mm)"

ITEM.model = "models/cotz/gamma/world/w_p90gamma.mdl"

ITEM.price = 19000
ITEM.width = 3
ITEM.height = 2
ITEM.unloadedweight = 2.78
ITEM.bulletweight = 0.0045

ITEM.class = "cw_cotz_gamma_p90gamma"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(-2.14919, -296.51073, 2.89981),
	ang = Angle(0, 90, 0),
	fov = 5.390,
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
						["Angles"] = Angle(6.329, -179.248, -178.796),
						["Model"] = "models/cotz/gamma/world/w_p90gamma.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(2.39, -5.688, -2.202),
						["UniqueID"] = "4298120027",
						["Bone"] = "spine 2",
						["Name"] = "p90gamma",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1682502437",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_p90gamma@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3126538567",
	},
},
}
