ITEM.name = "RPK-16 LMG (Drum) (5.56x45mm)"
ITEM.description = "RPK-16 LMG (Drum) converted to fire 5.56x45mm ammunition."
ITEM.longdesc = "The conversion takes 5.56x45mm ammunition. Check the chambering before loading rounds intended for a standard RPK-16 LMG (Drum)."
ITEM.category = "GAMMA Weapons (5.56x45mm)"

ITEM.model = "models/cotz/gamma/world/w_rpk74_16_drum.mdl"

ITEM.price = 37500
ITEM.width = 6
ITEM.height = 2
ITEM.unloadedweight = 4.65
ITEM.bulletweight = 0.011333333

ITEM.class = "cw_cotz_gamma_rpk74_16_drum_556x45"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(8.63207, -264.95281, 0.63423),
	ang = Angle(0, 90, 0),
	fov = 9.075,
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
						["Angles"] = Angle(4.247, -179.51, -179.139),
						["Model"] = "models/cotz/gamma/world/w_rpk74_16_drum.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(13.393, -5.416, -3.11),
						["UniqueID"] = "2472256946",
						["Bone"] = "spine 2",
						["Name"] = "rpk74_16_drum",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4089303570",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_rpk74_16_drum_556x45@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "359546851",
	},
},
}
