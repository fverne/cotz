ITEM.name = "Colt M1911A1 .45 ACP (ANARCHY)"
ITEM.description = "Colt M1911A1 (ANARCHY), chambered for .45 ACP."
ITEM.longdesc = "Designed by John Browning, the M1911 is an extremely reliable and robust pistol that remained the standard-issue side arm of the US military from 1911 to 1985. To this day, it remains very popular for military, police and civilian use around the world."
ITEM.category = "GAMMA Weapons (.45 ACP)"

ITEM.model = "models/cotz/gamma/world/w_colt1911_anarchy.mdl"

ITEM.price = 6600
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 1.075
ITEM.bulletweight = 0.020714286

ITEM.class = "cw_cotz_gamma_colt1911_anarchy"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(2.75784, -227.00665, 0.52703),
	ang = Angle(0, 90, 0),
	fov = 2.708,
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
						["Model"] = "models/cotz/gamma/world/w_colt1911_anarchy.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-8.011, 6.298, 2.181),
						["UniqueID"] = "3278917650",
						["Bone"] = "pelvis",
						["Name"] = "colt1911_anarchy",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2810824812",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_colt1911_anarchy@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2031843854",
	},
},
}
