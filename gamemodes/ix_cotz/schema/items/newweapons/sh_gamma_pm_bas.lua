ITEM.name = "Makarov PM"
ITEM.description = "Makarov PM, chambered for 9x18mm."
ITEM.longdesc = "This Soviet legacy is one of the best compact self-defence handguns available. Small, highly reliable, easy to use and easy to maintain, the Pistol Makarova was selected because of its simplicity, easy manufacturing, accuracy and reasonable stopping power. Unfortunately though, it loses out to modern pistols in its class in terms of weight, magazine size and general performance."
ITEM.category = "GAMMA Weapons (9x18mm)"

ITEM.model = "models/cotz/gamma/world/w_pm_bas.mdl"

ITEM.price = 900
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 0.73
ITEM.bulletweight = 0.010666667

ITEM.class = "cw_cotz_gamma_pm_bas"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(2.14743, -39.28429, 0.98214),
	ang = Angle(0, 90, 0),
	fov = 13.659,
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
						["Model"] = "models/cotz/gamma/world/w_pm_bas.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-7.361, 5.309, 1.508),
						["UniqueID"] = "4638145271",
						["Bone"] = "pelvis",
						["Name"] = "pm_bas",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1887277705",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_pm_bas@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2653376747",
	},
},
}
