ITEM.name = "Fort-17 (FORT17) (9x19mm)"
ITEM.description = "Fort-17 (FORT17) converted to fire 9x19mm ammunition."
ITEM.longdesc = "The conversion takes 9x19mm ammunition. Check the chambering before loading rounds intended for a standard Fort-17 (FORT17)."
ITEM.category = "GAMMA Weapons (9x19mm)"

ITEM.model = "models/cotz/gamma/world/fort17.mdl"

ITEM.price = 1500
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 0.74
ITEM.bulletweight = 0.012

ITEM.class = "cw_cotz_gamma_fort17_9x19"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(2.02749, -257.33262, 0.4395),
	ang = Angle(0, 90, 0),
	fov = 2.192,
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
						["Angles"] = Angle(-16.447, -95.444, -31.473),
						["Model"] = "models/cotz/gamma/world/fort17.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-8.255, 5.537, 2.335),
						["UniqueID"] = "3814239240",
						["Bone"] = "pelvis",
						["Name"] = "fort17",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2787856574",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_fort17_9x19@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2797794975",
	},
},
}
