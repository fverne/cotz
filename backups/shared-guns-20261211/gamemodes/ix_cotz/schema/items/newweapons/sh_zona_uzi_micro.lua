ITEM.name = "IMI Micro Uzi"
ITEM.description = "IMI Micro Uzi, chambered for 9x19MM."
ITEM.longdesc = "A boxy open-bolt design that feeds its magazine through the pistol grip."
ITEM.category = "ZONA Weapons (9x19mm)"

ITEM.model = "models/cotz/zona/uzi_micro/w_uzi_micro.mdl"

ITEM.price = 3500
ITEM.width = 3
ITEM.height = 1
ITEM.unloadedweight = 1.5
ITEM.bulletweight = 0.012

ITEM.class = "cw_cotz_zona_uzi_micro"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(-4.05881, -205.46977, -4.04031),
	ang = Angle(0, 90, 0),
	fov = 4.900,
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
						["Model"] = "models/cotz/zona/uzi_micro/w_uzi_micro.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(1.238, -3.863, -9.351),
						["UniqueID"] = "3660715683",
						["Bone"] = "spine 2",
						["Name"] = "uzi_micro",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2923888349",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_uzi_micro@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1616725183",
	},
},
}
