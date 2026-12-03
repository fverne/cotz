ITEM.name = "Steyr AUG A3"
ITEM.description = "Steyr AUG A3, chambered for 5.56x45mm."
ITEM.longdesc = "Chambered in 5.56x45 NATO. Steyr AUG A3 is a further improvement of both the A1 and A2. Having the same Picatinny Rail integration as the A2 in full-length, as well as coming with an external bolt release located above the magwell, the rifle is easily able to fit any ironsight or reflex sight, including any scope."
ITEM.category = "GAMMA Weapons (5.56x45mm)"

ITEM.model = "models/cotz/gamma/world/w_aug_a3.mdl"

ITEM.price = 33000
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 3.90
ITEM.bulletweight = 0.011333333

ITEM.class = "cw_cotz_gamma_aug_a3"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(1.48617, -247.6775, 1.50059),
	ang = Angle(0, 90, 0),
	fov = 8.045,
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
						["Model"] = "models/cotz/gamma/world/w_aug_a3.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(6.157, -5.653, -3.192),
						["UniqueID"] = "4137381594",
						["Bone"] = "spine 2",
						["Name"] = "aug_a3",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2463540900",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_aug_a3@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1022385350",
	},
},
}
