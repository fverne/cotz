ITEM.name = "Makarov PM Custom"
ITEM.description = "Makarov PM Custom, chambered for 9x18mm."
ITEM.longdesc = "This Soviet legacy is one of the best compact self-defence handguns available. Small, highly reliable, easy to use and easy to maintain, the Pistol Makarova was selected because of its simplicity, easy manufacturing, accuracy and reasonable stopping power. Unfortunately though, it loses out to modern pistols in its class in terms of weight, magazine size and general performance. The Custom includes a threaded barrel and tritium iron sights."
ITEM.category = "GAMMA Weapons (9x18mm)"

ITEM.model = "models/cotz/gamma/world/w_pm_bas_custom.mdl"

ITEM.price = 900
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 0.73
ITEM.bulletweight = 0.010666667

ITEM.class = "cw_cotz_gamma_pm_bas_custom"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(1.89611, -203.98864, 0.68655),
	ang = Angle(0, 90, 0),
	fov = 2.418,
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
						["Model"] = "models/cotz/gamma/world/w_pm_bas_custom.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-7.96, 5.39, 2.252),
						["UniqueID"] = "3743903125",
						["Bone"] = "pelvis",
						["Name"] = "pm_bas_custom",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2337449451",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_pm_bas_custom@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1433689993",
	},
},
}
