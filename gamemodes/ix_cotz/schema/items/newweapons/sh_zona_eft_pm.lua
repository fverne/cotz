ITEM.name = "Makarov PM"
ITEM.description = "Makarov PM, chambered for 9x18MM."
ITEM.longdesc = "The time-proven PM pistol (Pistolet Makarova - \"Makarov Pistol\", GAU Index - 56-A-125). Due to the ubiquitous spread of both the pistol and its ammunition, as well as its exceptional reliability, light weight, and compact size, the PM still sees wide service in both police, military, and security forces. Although the damage makes you wish for the best."
ITEM.category = "ZONA Weapons (9x18mm)"

ITEM.model = "models/cotz/zona/eft_pm/w_eft_pm.mdl"

ITEM.price = 300
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 2
ITEM.bulletweight = 0.01

ITEM.class = "cw_cotz_zona_eft_pm"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(5.66795, -204.93197, 0.71156),
	ang = Angle(0, 90, 0),
	fov = 2.318,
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
						["Model"] = "models/cotz/zona/eft_pm/w_eft_pm.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-6.856, 8.623, 0.393),
						["UniqueID"] = "2125955859",
						["Bone"] = "pelvis",
						["Name"] = "eft_pm",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3938618221",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_eft_pm@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "5182347535",
	},
},
}
