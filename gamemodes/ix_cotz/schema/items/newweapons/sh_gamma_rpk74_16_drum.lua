ITEM.name = "RPK-16 LMG (Drum)"
ITEM.description = "RPK-16 LMG (Drum), chambered for 5.45x39mm."
ITEM.longdesc = "Designed as a private venture by Kalashnikov Concern and intended for use by the Russian Army and special forces, the RPK-16 is based on the AK-12 assault rifle and is the proposed replacement for the venerable RPK-74. Capable of a hyperburst fire mode."
ITEM.category = "GAMMA Weapons (5.45x39mm)"

ITEM.model = "models/cotz/gamma/world/rpk74_16_drum.mdl"

ITEM.price = 37500
ITEM.width = 6
ITEM.height = 2
ITEM.unloadedweight = 4.5
ITEM.bulletweight = 0.010666667

ITEM.class = "cw_cotz_gamma_rpk74_16_drum"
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
						["Model"] = "models/cotz/gamma/world/rpk74_16_drum.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(13.393, -5.416, -3.11),
						["UniqueID"] = "4349741240",
						["Bone"] = "spine 2",
						["Name"] = "rpk74_16_drum",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1731088582",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_rpk74_16_drum@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3113783972",
	},
},
}
