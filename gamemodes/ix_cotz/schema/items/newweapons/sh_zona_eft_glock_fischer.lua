ITEM.name = "Glock 17 Fischer"
ITEM.description = "Glock 17 Fischer, chambered for 9x19MM."
ITEM.longdesc = "Glock 17 is an Austrian pistol designed by Glock company for the Austrian army purposes. Thanks to both to its impressive combat characteristics and reliablity gained wide recognition and popularity also as a police, shooting sports and civilian self-defence weapon. This variant holds a built in suppressor made by Fischer Development, and a mount setup with a tactical laser and flashlight. Can use small red dots."
ITEM.category = "ZONA Weapons (9x19mm)"

ITEM.model = "models/cotz/zona/eft_glock_fischer/w_eft_glock_fischer.mdl"

ITEM.price = 7400
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 0.825
ITEM.bulletweight = 0.012

ITEM.class = "cw_cotz_zona_eft_glock_fischer"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(5.66171, -204.99135, 1.49776),
	ang = Angle(0, 90, 0),
	fov = 4.052,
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
						["Model"] = "models/cotz/zona/eft_glock_fischer/w_eft_glock_fischer.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-7.229, 8.39, -0.261),
						["UniqueID"] = "5254967394",
						["Bone"] = "pelvis",
						["Name"] = "eft_glock_fischer",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1296148508",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_eft_glock_fischer@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2204326526",
	},
},
}
