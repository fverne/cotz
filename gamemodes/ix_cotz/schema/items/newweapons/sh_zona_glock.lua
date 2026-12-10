ITEM.name = "Glock 17"
ITEM.description = "Glock 17, chambered for 9x19MM."
ITEM.longdesc = "Reliability, durability and simplicity have made the Glock 19 one of the most widely used sidearms in law enforcement. Due to its reduced dimensions when compared to the Glock 17, it is ideal for use as a backup weapon or for concealed carry purposes."
ITEM.category = "ZONA Weapons (9x19mm)"

ITEM.model = "models/cotz/zona/glock/w_glock.mdl"

ITEM.price = 4800
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 0.625
ITEM.bulletweight = 0.012

ITEM.class = "cw_cotz_zona_glock"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(-2.48718, -205.5125, -3.20411),
	ang = Angle(0, 90, 0),
	fov = 3.072,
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
						["Model"] = "models/cotz/zona/glock/w_glock.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-4.971, 1.972, 6.258),
						["UniqueID"] = "1174226497",
						["Bone"] = "pelvis",
						["Name"] = "glock",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4864593471",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_glock@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3956413533",
	},
},
}
