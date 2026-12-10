ITEM.name = "HK MP7A1 (TAN)"
ITEM.description = "HK MP7A1 (TAN), chambered for 9x19MM."
ITEM.longdesc = "The HK MP7 submachine gun is extremely compact, lightweight, can be used in very confined spaces, and is practically recoil-free. It can be carried continuously, making it the ideal personal weapon for the soldier of today. Those who carry it will be suitably armed for the broadest range of operations. Manufactured by Heckler & Koch."
ITEM.category = "ZONA Weapons (9x19mm)"

ITEM.model = "models/cotz/zona/eft_mp7_tan/w_eft_mp7_tan.mdl"

ITEM.price = 9600
ITEM.width = 3
ITEM.height = 2
ITEM.unloadedweight = 2.1
ITEM.bulletweight = 0.012

ITEM.class = "cw_cotz_zona_eft_mp7_tan"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(-9.09665, -205.74595, -2.7991),
	ang = Angle(0, 90, 0),
	fov = 8.531,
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
						["Angles"] = Angle(6.327, -179.251, -178.795),
						["Model"] = "models/cotz/zona/eft_mp7_tan/w_eft_mp7_tan.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-3.909, -3.628, -8.679),
						["UniqueID"] = "3866183044",
						["Bone"] = "spine 2",
						["Name"] = "eft_mp7_tan",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2189938170",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_eft_mp7_tan@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1277040536",
	},
},
}
