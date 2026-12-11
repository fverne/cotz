ITEM.name = "AK-104 Alpha"
ITEM.description = "AK-104 Alpha, chambered for 7.62x39MM."
ITEM.longdesc = "A compact version of the AK-103 rifle featuring a shortened barrel. The rifle is designed with modern and composite materials to significantly reduce weight and improve accuracy. The \"Alpha\" features a multi-point Picatinny rail and a vertical foregrip among a multitude of other internal modifications. This weapon has earned its name."
ITEM.category = "ZONA Weapons (7.62x39mm)"

ITEM.model = "models/cotz/zona/ak104_alfa/w_ak104_alfa.mdl"

ITEM.price = 20500
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 2.5
ITEM.bulletweight = 0.016

ITEM.class = "cw_cotz_zona_ak104_alfa"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(10.20666, -205.19409, -1.28095),
	ang = Angle(0, 90, 0),
	fov = 9.520,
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
						["Model"] = "models/cotz/zona/ak104_alfa/w_ak104_alfa.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(14.96, -3.872, -3.655),
						["UniqueID"] = "1516511989",
						["Bone"] = "spine 2",
						["Name"] = "ak104_alfa",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "5075954315",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_ak104_alfa@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3761715433",
	},
},
}
