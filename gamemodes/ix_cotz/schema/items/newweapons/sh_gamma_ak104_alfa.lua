ITEM.name = "AK-104 \"Alpha\" (ALFA)"
ITEM.description = "AK-104 \"Alpha\" (ALFA), chambered for 7.62x39mm."
ITEM.longdesc = "A compact version of the AK-103 rifle featuring a shortened barrel. The rifle is designed with modern and composite materials to significantly reduce weight and improve accuracy. The \"Alpha\" features a multi-point Picatinny rail and a vertical foregrip among a multitude of other internal modifications. This weapon has earned its name."
ITEM.category = "GAMMA Weapons (7.62x39mm)"

ITEM.model = "models/cotz/gamma/world/ak104_alfa.mdl"

ITEM.price = 20500
ITEM.width = 4
ITEM.height = 2
ITEM.unloadedweight = 2.500
ITEM.bulletweight = 0.016

ITEM.class = "cw_cotz_gamma_ak104_alfa"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(4.71897, -204.01226, 0.07966),
	ang = Angle(0, 90, 0),
	fov = 9.499,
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
						["Model"] = "models/cotz/gamma/world/ak104_alfa.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(9.53, -5.21, -3.956),
						["UniqueID"] = "2928010142",
						["Bone"] = "spine 2",
						["Name"] = "ak104_alfa",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3664456672",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_ak104_alfa@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4367907202",
	},
},
}
