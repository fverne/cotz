ITEM.name = "Makarov PM (Tactical)"
ITEM.description = "Makarov PM (Tactical), chambered for 9x18MM."
ITEM.longdesc = "The time-proven PM pistol (Pistolet Makarova - \"Makarov Pistol\", GAU Index - 56-A-125). Due to the ubiquitous spread of both the pistol and its ammunition, as well as its exceptional reliability, light weight, and compact size, the PM still sees wide service in both police, military, and security forces. Although the damage makes you wish for the best."
ITEM.category = "ZONA Weapons (9x18mm)"

ITEM.model = "models/cotz/zona/eft_pm_tac/w_eft_pm_tac.mdl"

ITEM.price = 300
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 2
ITEM.bulletweight = 0.01

ITEM.class = "cw_cotz_zona_eft_pm_tac"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(5.47309, -205.01026, 0.69061),
	ang = Angle(0, 90, 0),
	fov = 2.413,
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
						["Model"] = "models/cotz/zona/eft_pm_tac/w_eft_pm_tac.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-6.796, 8.427, 0.445),
						["UniqueID"] = "2702151177",
						["Bone"] = "pelvis",
						["Name"] = "eft_pm_tac",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3303704183",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_eft_pm_tac@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4743543829",
	},
},
}
