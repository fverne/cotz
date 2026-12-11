ITEM.name = "Remington 700"
ITEM.description = "Remington 700, chambered for 7.62x51MM."
ITEM.longdesc = "The Remington Model 700 is a series of bolt-action centerfire rifles manufactured by Remington Arms since 1962."
ITEM.category = "ZONA Weapons (7.62x51mm)"

ITEM.model = "models/cotz/zona/remington700_bas/w_remington700_bas.mdl"

ITEM.price = 36000
ITEM.width = 6
ITEM.height = 1
ITEM.unloadedweight = 3.96
ITEM.bulletweight = 0.02533

ITEM.class = "cw_cotz_zona_remington700_bas"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(6.47806, -205.18339, 0.5127),
	ang = Angle(0, 90, 0),
	fov = 15.370,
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
						["Model"] = "models/cotz/zona/remington700_bas/w_remington700_bas.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(11.209, -3.923, -3.66),
						["UniqueID"] = "2323347456",
						["Bone"] = "spine 2",
						["Name"] = "remington700_bas",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3732316286",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_remington700_bas@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "5105541660",
	},
},
}
