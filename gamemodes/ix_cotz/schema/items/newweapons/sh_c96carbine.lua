ITEM.name = "APS Stechkin (7.62x25mm)"
ITEM.description = "APS Stechkin converted to fire 7.62x25mm ammunition."
ITEM.longdesc = "The conversion takes 7.62x25mm ammunition. Check the chambering before loading rounds intended for a standard APS Stechkin."
ITEM.category = "GAMMA Weapons (7.62x25mm)"

ITEM.model = "models/cotz/gamma/world/w_aps.mdl"

ITEM.price = 6750
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 1.02
ITEM.bulletweight = 0.010625

ITEM.class = "cw_cotz_gamma_aps_762x25"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(2.76262, -110.51568, 0.94472),
	ang = Angle(0, 90, 0),
	fov = 6.093,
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
						["Model"] = "models/cotz/gamma/world/w_aps.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-7.711, 6.023, 1.55),
						["UniqueID"] = "1615434596",
						["Bone"] = "pelvis",
						["Name"] = "aps",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "391029746",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_aps_762x25@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2387079752",
	},
},
}
