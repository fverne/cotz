ITEM.name = "Beretta Px4 Storm (9x18mm)"
ITEM.description = "Beretta Px4 Storm converted to fire 9x18mm ammunition."
ITEM.longdesc = "The conversion takes 9x18mm ammunition. Check the chambering before loading rounds intended for a standard Beretta Px4 Storm."
ITEM.category = "GAMMA Weapons (9x18mm)"

ITEM.model = "models/cotz/zona/beretta_camo/w_beretta_camo.mdl"

ITEM.price = 3000
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 0.95
ITEM.bulletweight = 0.010666667

ITEM.class = "cw_cotz_gamma_beretta_camo_9x18"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(1.02786, -204.64647, -0.46319),
	ang = Angle(0, 90, 0),
	fov = 2.832,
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
						["Model"] = "models/cotz/zona/beretta_camo/w_beretta_camo.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-6.865, 4.72, 3.18),
						["UniqueID"] = "4712526170",
						["Bone"] = "pelvis",
						["Name"] = "beretta_camo",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1829677348",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_beretta_camo_9x18@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2729990982",
	},
},
}
