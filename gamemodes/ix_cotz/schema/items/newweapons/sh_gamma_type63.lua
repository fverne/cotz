ITEM.name = "Type 63"
ITEM.description = "Type 63, chambered for 7.62x39mm."
ITEM.longdesc = "A fully-automatic, rotating bolt assault rifle bearing a striking resemblance to the Soviet-made SKS. The Type 63 was intended to replace the Type 56 semi-automatic carbine in Chinese service when military infantry needed a compromise between firepower and long range accuracy."
ITEM.category = "GAMMA Weapons (7.62x39mm)"

ITEM.model = "models/cotz/gamma/world/w_type63.mdl"

ITEM.price = 17800
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 3.864
ITEM.bulletweight = 0.016

ITEM.class = "cw_cotz_gamma_type63"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(7.66164, -186.37688, -0.32351),
	ang = Angle(0, 90, 0),
	fov = 13.029,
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
						["Model"] = "models/cotz/gamma/world/w_type63.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(12.488, -4.864, -4.34),
						["UniqueID"] = "1070223603",
						["Bone"] = "spine 2",
						["Name"] = "type63",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4893689997",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_type63@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4195711727",
	},
},
}
