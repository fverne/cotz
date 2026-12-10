ITEM.name = "AK-12 Preacher"
ITEM.description = "AK-12 Preacher, chambered for 5.45x39MM."
ITEM.longdesc = "A rare stuff. Modified version of AK-12 2012. Mainly used by the Monolith squad commanders fuction. Has several modes of firing: automatic, single and three rounds."
ITEM.category = "ZONA Weapons (5.45x39mm)"

ITEM.model = "models/cotz/zona/ak12_mono_com/w_ak12_mono_com.mdl"

ITEM.price = 15000
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 2.8
ITEM.bulletweight = 0.01067

ITEM.class = "cw_cotz_zona_ak12_mono_com"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(-2.66736, -205.59763, -1.31297),
	ang = Angle(0, 90, 0),
	fov = 9.563,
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
						["Model"] = "models/cotz/zona/ak12_mono_com/w_ak12_mono_com.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(2.318, -3.664, -6.49),
						["UniqueID"] = "1804959379",
						["Bone"] = "spine 2",
						["Name"] = "ak12_mono_com",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4284258029",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_ak12_mono_com@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3511307407",
	},
},
}
