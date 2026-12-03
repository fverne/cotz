ITEM.name = "PM"
ITEM.description = "A compact, steel-framed Makarov pistol chambered for 9x18mm."
ITEM.longdesc = "This Soviet legacy is one of the best compact self-defence handguns available. Small, highly reliable, easy to use and easy to maintain, the Pistol Makarova was selected because of its simplicity, easy manufacturing, accuracy and reasonable stopping power. Unfortunately though, it loses out to modern pistols in its class in terms of weight, magazine size and general performance."
ITEM.category = "GAMMA Weapons (9x18mm)"

ITEM.model = "models/cotz/gamma/world/w_pm.mdl"

ITEM.price = 900
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 0.73
ITEM.bulletweight = 0.010666667

ITEM.class = "cw_cotz_gamma_pm"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = true
ITEM.validAttachments = {"md_tundra9mm"}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(1.20839, -175.22016, 0.28587),
	ang = Angle(0, 90, 0),
	fov = 3.1,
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
						["Model"] = "models/cotz/gamma/world/w_pm.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-7.731, 4.858, 2.793),
						["UniqueID"] = "4294515707",
						["Bone"] = "pelvis",
						["Name"] = "pm",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1677718405",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_pm@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3114676711",
	},
},
}
