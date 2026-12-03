ITEM.name = "PP-19-01 Vityaz [Kit]"
ITEM.description = "PP-19-01 Vityaz [Kit], chambered for 9x19mm."
ITEM.longdesc = "A 9x19mm Parabellum submachine gun developed from the PP-19 Bizon. Based on the AK-74 and even sharing most of its parts, it is considered to be the \"MP5 of the Russian Federation\"."
ITEM.category = "GAMMA Weapons (9x19mm)"

ITEM.model = "models/cotz/gamma/world/w_vityaz_vitup.mdl"

ITEM.price = 17500
ITEM.width = 3
ITEM.height = 2
ITEM.unloadedweight = 2.9
ITEM.bulletweight = 0.012

ITEM.class = "cw_cotz_gamma_vityaz_vitup"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(2.98821, -258.30142, 0.69341),
	ang = Angle(0, 90, 0),
	fov = 6.657,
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
						["Model"] = "models/cotz/gamma/world/w_vityaz_vitup.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(7.737, -5.387, -3.834),
						["UniqueID"] = "2863118757",
						["Bone"] = "spine 2",
						["Name"] = "vityaz_vitup",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3201458651",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_vityaz_vitup@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4579435449",
	},
},
}
