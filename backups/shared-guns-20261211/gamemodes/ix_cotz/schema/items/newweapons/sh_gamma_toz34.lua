ITEM.name = "TOZ-34"
ITEM.description = "TOZ-34, chambered for 12 Gauge."
ITEM.longdesc = "A double barrel hunting shotgun, a classic Russian design popular with hunters and loners alike.\nThe cheap price and long barrel makes it useful for engaging animals and unarmed targets at ranges up to fifty meters.\nThe over-and-under barrel placement helps to place shots in the center, but makes the gun more mechanically complex."
ITEM.category = "GAMMA Weapons (12 Gauge)"

ITEM.model = "models/cotz/gamma/world/w_toz34.mdl"

ITEM.price = 7500
ITEM.width = 6
ITEM.height = 1
ITEM.unloadedweight = 3.2
ITEM.bulletweight = 0.045

ITEM.class = "cw_cotz_gamma_toz34"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(9.37452, -224.26757, -1.20605),
	ang = Angle(0, 90, 0),
	fov = 11.131,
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
						["Angles"] = Angle(6.329, -179.248, -178.796),
						["Model"] = "models/cotz/gamma/world/w_toz34.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(14.296, -5.622, -5.012),
						["UniqueID"] = "4493749203",
						["Bone"] = "spine 2",
						["Name"] = "toz34",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2006967213",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_toz34@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2785419727",
	},
},
}
