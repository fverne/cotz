ITEM.name = "L.A.R. Grizzly Win Mag .357"
ITEM.description = "L.A.R. Grizzly Win Mag, chambered for .357 Magnum."
ITEM.longdesc = "Designed by John Browning, the M1911 is an extremely reliable and robust pistol that remained the standard-issue side arm of the US military from 1911 to 1985. To this day, it remains very popular for military, police and civilian use around the world."
ITEM.category = "GAMMA Weapons (.357 Magnum)"

ITEM.model = "models/cotz/gamma/world/w_colt1911_camo.mdl"

ITEM.price = 14000
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 1.114
ITEM.bulletweight = 0.016153846

ITEM.class = "cw_cotz_gamma_colt1911_camo"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(2.90215, -254.82206, 0.89887),
	ang = Angle(0, 90, 0),
	fov = 2.684,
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
						["Angles"] = Angle(-21.645, -95.326, -30.628),
						["Model"] = "models/cotz/gamma/world/w_colt1911_camo.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-8.325, 6.372, 1.902),
						["UniqueID"] = "3157989432",
						["Bone"] = "pelvis",
						["Name"] = "colt1911_camo",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2822111302",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_colt1911_camo@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1989165604",
	},
},
}
