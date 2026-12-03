ITEM.name = "Beretta Px4 Storm (9x18mm)"
ITEM.description = "Beretta Px4 Storm converted to fire 9x18mm ammunition."
ITEM.longdesc = "The conversion takes 9x18mm ammunition. Check the chambering before loading rounds intended for a standard Beretta Px4 Storm."
ITEM.category = "GAMMA Weapons (9x18mm)"

ITEM.model = "models/cotz/gamma/world/w_beretta_camo.mdl"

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
	pos = Vector(2.35691, -308.62988, 0.68836),
	ang = Angle(0, 90, 0),
	fov = 2.146,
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
						["Model"] = "models/cotz/gamma/world/w_beretta_camo.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-8.565, 5.86, 2.161),
						["UniqueID"] = "412783231",
						["Bone"] = "pelvis",
						["Name"] = "beretta_camo",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3117555985",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_beretta_camo_9x18@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2885798558",
	},
},
}
