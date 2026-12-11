ITEM.name = "Howa Type 20"
ITEM.description = "Howa Type 20, chambered for 5.56x45mm."
ITEM.longdesc = "A a gas operated, select-fire assault rifle appearing to be an amalgam of many modern weapons such as the FN SCAR-16, SIG 516 and HK 416, with hardly any original features to distinguish it. However, this is not necessarily a bad thing as typical requirements for a military weapon tend to include reliability, durability, ease of maintenance and combat effectiveness; all of which the Howa Type 20 effectively check."
ITEM.category = "GAMMA Weapons (5.56x45mm)"

ITEM.model = "models/cotz/gamma/world/w_howa20.mdl"

ITEM.price = 29000
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 3.050
ITEM.bulletweight = 0.011333333

ITEM.class = "cw_cotz_gamma_howa20"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(6.85779, -181.22877, 1.22042),
	ang = Angle(0, 90, 0),
	fov = 12.180,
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
						["Model"] = "models/cotz/gamma/world/w_howa20.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(11.52, -4.996, -2.891),
						["UniqueID"] = "2106015764",
						["Bone"] = "spine 2",
						["Name"] = "howa20",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3916552298",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_howa20@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "5223221768",
	},
},
}
