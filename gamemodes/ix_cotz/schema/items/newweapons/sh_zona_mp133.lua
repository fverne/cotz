ITEM.name = "MP-133"
ITEM.description = "MP-133, chambered for 12 Gauge."
ITEM.longdesc = "An evolution of the earlier IZh-81 pump action shotgun, the MP-133 was intended for civilian and security markets as a reliable and practical hunting and self-defence weapon."
ITEM.category = "ZONA Weapons (12 Gauge)"

ITEM.model = "models/cotz/zona/mp133/w_mp133.mdl"

ITEM.price = 11500
ITEM.width = 5
ITEM.height = 1
ITEM.unloadedweight = 3.3
ITEM.bulletweight = 0.045

ITEM.class = "cw_cotz_zona_mp133"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(-5.90569, -205.25626, -1.40185),
	ang = Angle(0, 90, 0),
	fov = 13.260,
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
						["Model"] = "models/cotz/zona/mp133/w_mp133.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-0.887, -4.049, -6.928),
						["UniqueID"] = "1718506833",
						["Bone"] = "spine 2",
						["Name"] = "mp133",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4337155375",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_mp133@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3424749389",
	},
},
}
