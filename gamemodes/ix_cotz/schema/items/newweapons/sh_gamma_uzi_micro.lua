ITEM.name = "IMI Micro Uzi"
ITEM.description = "IMI Micro Uzi, chambered for 9x19mm."
ITEM.longdesc = "A boxy open-bolt design that feeds its magazine through the pistol grip."
ITEM.category = "GAMMA Weapons (Extra Ports)"

ITEM.model = "models/cotz/gamma/world/uzi_micro.mdl"

ITEM.price = 7500
ITEM.width = 3
ITEM.height = 2
ITEM.unloadedweight = 3.5
ITEM.bulletweight = 0.008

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
						["Angles"] = Angle(4.247, -179.51, -179.139),
						["Model"] = "models/cotz/gamma/world/uzi_micro.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(6.388, -4.808, -3.876),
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
