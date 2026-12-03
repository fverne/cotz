ITEM.name = "IMI Micro Uzi"
ITEM.description = "IMI Micro Uzi, chambered for 9x19mm."
ITEM.longdesc = "A boxy open-bolt design that feeds its magazine through the pistol grip."
ITEM.category = "GAMMA Weapons (9x19mm)"

ITEM.model = "models/cotz/gamma/world/w_uzi_micro.mdl"

ITEM.price = 7500
ITEM.width = 3
ITEM.height = 2
ITEM.unloadedweight = 1.5
ITEM.bulletweight = 0.012

ITEM.class = "cw_cotz_gamma_uzi_micro"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(1.59448, -150.63468, 0.39906),
	ang = Angle(0, 90, 0),
	fov = 6.638,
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
						["Model"] = "models/cotz/gamma/world/w_uzi_micro.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(6.377, -4.77, -4.294),
						["UniqueID"] = "4125005047",
						["Bone"] = "spine 2",
						["Name"] = "uzi_micro",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2450750601",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_uzi_micro@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1001506539",
	},
},
}
