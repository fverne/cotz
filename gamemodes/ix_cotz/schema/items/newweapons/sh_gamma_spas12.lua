ITEM.name = "SPAS-12"
ITEM.description = "SPAS-12, chambered for 12 Gauge."
ITEM.longdesc = "The SPAS-12 can be switched between pump and gas operation with a button on its forend."
ITEM.category = "GAMMA Weapons (12 Gauge)"

ITEM.model = "models/cotz/gamma/world/w_spas12.mdl"

ITEM.price = 14000
ITEM.width = 6
ITEM.height = 1
ITEM.unloadedweight = 4.13
ITEM.bulletweight = 0.045

ITEM.class = "cw_cotz_gamma_spas12"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(12.65635, -178.61212, 1.21847),
	ang = Angle(0, 90, 0),
	fov = 10.453,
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
						["Model"] = "models/cotz/gamma/world/w_spas12.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(17.285, -5.035, -2.251),
						["UniqueID"] = "3969469561",
						["Bone"] = "spine 2",
						["Name"] = "spas12",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2556478471",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_spas12@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1179024997",
	},
},
}
