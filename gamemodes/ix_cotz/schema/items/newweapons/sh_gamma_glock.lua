ITEM.name = "Glock 19"
ITEM.description = "Glock 19, chambered for 9x19mm."
ITEM.longdesc = "Reliability, durability and simplicity have made the Glock 19 one of the most widely used sidearms in law enforcement. Due to its reduced dimensions when compared to the Glock 17, it is ideal for use as a backup weapon or for concealed carry purposes."
ITEM.category = "GAMMA Weapons (9x19mm)"

ITEM.model = "models/cotz/gamma/world/w_glock.mdl"

ITEM.price = 4800
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 0.625
ITEM.bulletweight = 0.012

ITEM.class = "cw_cotz_gamma_glock"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(1.74792, -116.8261, 0.24701),
	ang = Angle(0, 90, 0),
	fov = 5.261,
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
						["Model"] = "models/cotz/gamma/world/w_glock.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-7.296, 5.231, 2.409),
						["UniqueID"] = "2794184636",
						["Bone"] = "pelvis",
						["Name"] = "glock",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3261413314",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_glock@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4500417952",
	},
},
}
