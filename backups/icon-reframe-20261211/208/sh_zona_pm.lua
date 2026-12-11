ITEM.name = "PM"
ITEM.description = "PM, chambered for 9x18MM."
ITEM.longdesc = "This Soviet legacy is the most common pistol in the Zone and is one of the best compact self-defence handguns available. It is small, highly reliable, easy to use and maintain in working order. It also suffers from several drawbacks, including short range, low firing accuracy and poor stopping power, while also losing out to modern pistols in its class in terms of weight and magazine size. In 1951, the Pistol Makarova was selected because of its simplicity, easy manufacturing, accuracy, and reasonable stopping power."
ITEM.category = "ZONA Weapons (9x18mm)"

ITEM.model = "models/cotz/zona/pm/w_pm.mdl"

ITEM.price = 300
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 0.73
ITEM.bulletweight = 0.01

ITEM.class = "cw_cotz_zona_pm"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(1.87812, -204.68773, 0.77267),
	ang = Angle(0, 90, 0),
	fov = 2.626,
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
						["Model"] = "models/cotz/zona/pm/w_pm.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-7.421, 5.164, 1.858),
						["UniqueID"] = "4842604316",
						["Bone"] = "pelvis",
						["Name"] = "pm",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1154273122",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_pm@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2599884032",
	},
},
}
