ITEM.name = "AK-74 \"PMC\" (5.56x45mm)"
ITEM.description = "AK-74 \"PMC\" converted to fire 5.56x45mm ammunition."
ITEM.longdesc = "The conversion takes 5.56x45mm ammunition. Check the chambering before loading rounds intended for a standard AK-74 \"PMC\"."
ITEM.category = "GAMMA Weapons (5.56x45mm)"

ITEM.model = "models/cotz/gamma/world/w_ak74_pmc.mdl"

ITEM.price = 15000
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 3.55
ITEM.bulletweight = 0.011333333

ITEM.class = "cw_cotz_gamma_ak74_pmc_556x45"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(6.18993, -203.82672, -0.31821),
	ang = Angle(0, 90, 0),
	fov = 10.374,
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
						["Model"] = "models/cotz/gamma/world/w_ak74_pmc.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(11.027, -5.354, -4.242),
						["UniqueID"] = "2291356624",
						["Bone"] = "spine 2",
						["Name"] = "ak74_pmc",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3007876208",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_ak74_pmc_556x45@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "563888626",
	},
},
}
