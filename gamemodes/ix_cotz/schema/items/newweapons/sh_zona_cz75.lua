ITEM.name = "CZ-75"
ITEM.description = "CZ-75, chambered for 9x19MM."
ITEM.longdesc = "Developed by the Koucky brothers, this semi-automatic pistol was intended for the export market. The CZ-75 accumulated the best features from many preceding designs with the resulting pistol being aesthetically attractive, comfortable, accurate and reliable in operation."
ITEM.category = "ZONA Weapons (9x19mm)"

ITEM.model = "models/cotz/zona/cz75/w_cz75.mdl"

ITEM.price = 3600
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 1.12
ITEM.bulletweight = 0.012

ITEM.class = "cw_cotz_zona_cz75"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(0.48104, -205.05176, -0.83093),
	ang = Angle(0, 90, 0),
	fov = 3.364,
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
						["Angles"] = Angle(-21.647, -95.327, -30.627),
						["Model"] = "models/cotz/zona/cz75/w_cz75.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-6.375, 4.205, 3.484),
						["UniqueID"] = "1221140071",
						["Bone"] = "pelvis",
						["Name"] = "cz75",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4776261145",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_cz75@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4078316667",
	},
},
}
