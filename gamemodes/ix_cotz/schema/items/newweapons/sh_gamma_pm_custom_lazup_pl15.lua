ITEM.name = "Makarov PM Pistol 9x18"
ITEM.description = "Makarov PM Pistol 9x18, chambered for 9x18mm."
ITEM.longdesc = "This Soviet legacy is one of the best compact self-defence handguns available. Small, highly reliable, easy to use and easy to maintain, the Pistol Makarova was selected because of its simplicity, easy manufacturing, accuracy and reasonable stopping power. Unfortunately though, it loses out to modern pistols in its class in terms of weight, magazine size and general performance."
ITEM.category = "GAMMA Weapons (9x18mm)"

ITEM.model = "models/cotz/gamma/world/w_pm_custom_lazup_pl15.mdl"

ITEM.price = 900
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 0.73
ITEM.bulletweight = 0.010666667

ITEM.class = "cw_cotz_gamma_pm_custom_lazup_pl15"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(1.15121, -191.48813, 0.12971),
	ang = Angle(0, 90, 0),
	fov = 2.576,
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
						["Model"] = "models/cotz/gamma/world/w_pm_custom_lazup_pl15.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-7.716, 4.847, 2.967),
						["UniqueID"] = "1320102078",
						["Bone"] = "pelvis",
						["Name"] = "pm_custom_lazup_pl15",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "5281280192",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_pm_custom_lazup_pl15@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3839636130",
	},
},
}
