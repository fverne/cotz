ITEM.name = "APS Stechkin (9x19mm)"
ITEM.description = "APS Stechkin converted to fire 9x19mm ammunition."
ITEM.longdesc = "The conversion takes 9x19mm ammunition. Check the chambering before loading rounds intended for a standard APS Stechkin."
ITEM.category = "GAMMA Weapons (9x19mm)"

ITEM.model = "models/cotz/gamma/world/w_aps.mdl"

ITEM.price = 7500
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 1.08
ITEM.bulletweight = 0.012

ITEM.class = "cw_cotz_gamma_aps_9x19"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(2.76261, -110.51568, 0.94471),
	ang = Angle(0, 90, 0),
	fov = 6.644,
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
						["Model"] = "models/cotz/gamma/world/w_aps.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-7.904, 5.99, 1.379),
						["UniqueID"] = "575269431",
						["Bone"] = "pelvis",
						["Name"] = "aps",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "307824835",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_aps_9x19@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "521339953",
	},
},
}
