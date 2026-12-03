ITEM.name = "RPK-16 LMG"
ITEM.description = "RPK-16 LMG, chambered for 5.45x39mm."
ITEM.longdesc = "Designed as a private venture by Kalashnikov Concern and intended for use by the Russian Army and special forces, the RPK-16 is based on the AK-12 assault rifle and is the proposed replacement for the venerable RPK-74. Capable of a hyperburst fire mode."
ITEM.category = "GAMMA Weapons (5.45x39mm)"

ITEM.model = "models/cotz/gamma/world/w_rpk74_16.mdl"

ITEM.price = 37500
ITEM.width = 6
ITEM.height = 2
ITEM.unloadedweight = 3.872
ITEM.bulletweight = 0.010666667

ITEM.class = "cw_cotz_gamma_rpk74_16"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(5.64263, -204.37865, 0.39839),
	ang = Angle(0, 90, 0),
	fov = 10.358,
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
						["Model"] = "models/cotz/gamma/world/w_rpk74_16.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(10.4, -4.74, -3.848),
						["UniqueID"] = "3444605819",
						["Bone"] = "spine 2",
						["Name"] = "rpk74_16",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3106507525",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_rpk74_16@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1736137063",
	},
},
}
