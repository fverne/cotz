ITEM.name = "PM (BAS)"
ITEM.description = "PM (BAS), chambered for 9x18MM."
ITEM.longdesc = "This Soviet legacy is the most common pistol in the Zone and is one of the best compact self-defence handguns available. It is small, highly reliable, easy to use and maintain in working order. It also suffers from several drawbacks, including short range, low firing accuracy and poor stopping power, while also losing out to modern pistols in its class in terms of weight and magazine size. In 1951, the Pistol Makarova was selected because of its simplicity, easy manufacturing, accuracy, and reasonable stopping power."
ITEM.category = "ZONA Weapons (9x18mm)"

ITEM.model = "models/cotz/zona/pm_bas/w_pm_bas.mdl"

ITEM.price = 300
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 0.73
ITEM.bulletweight = 0.01

ITEM.class = "cw_cotz_zona_pm_bas"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(17.19511, -208.17878, -0.46819),
	ang = Angle(0, 90, 0),
	fov = 2.639,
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
						["Angles"] = Angle(-21.647, -95.327, -30.627),
						["Model"] = "models/cotz/zona/pm_bas/w_pm_bas.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-2.503, 18.741, -4.453),
						["UniqueID"] = "1464891199",
						["Bone"] = "pelvis",
						["Name"] = "pm_bas",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "5153333057",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_pm_bas@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3715851555",
	},
},
}
