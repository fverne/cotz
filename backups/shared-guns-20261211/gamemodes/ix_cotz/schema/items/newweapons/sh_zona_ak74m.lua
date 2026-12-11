ITEM.name = "AK-74M"
ITEM.description = "AK-74M, chambered for 5.45x39MM."
ITEM.longdesc = "An improved version of the AK-74 and the service rifle of the Russian Federation, designed with modern and composite materials to significantly reduce weight and improve accuracy. Each AK-74M is fitted with a side-rail bracket for mounting optics."
ITEM.category = "ZONA Weapons (5.45x39mm)"

ITEM.model = "models/cotz/zona/ak74m/w_ak74m.mdl"

ITEM.price = 18500
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 3.4
ITEM.bulletweight = 0.01067

ITEM.class = "cw_cotz_zona_ak74m"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(-10.44879, -205.98231, -3.45488),
	ang = Angle(0, 90, 0),
	fov = 10.830,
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
						["Model"] = "models/cotz/zona/ak74m/w_ak74m.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-5.183, -3.423, -9.484),
						["UniqueID"] = "5122116592",
						["Bone"] = "spine 2",
						["Name"] = "ak74m",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1428472718",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_ak74m@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2340585964",
	},
},
}
