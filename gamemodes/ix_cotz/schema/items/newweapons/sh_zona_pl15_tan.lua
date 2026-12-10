ITEM.name = "Lebedev PL-15 Pistol (TAN)"
ITEM.description = "Lebedev PL-15 Pistol (TAN), chambered for 9x19MM."
ITEM.longdesc = "A Russian recoil-operated, locked-breech, semi-automatic pistol, using a modified Browning cam-lock system adapted from the Browning Hi-Power pistol. Built for police and military use, the PL-15's key focus was on ergonomics and safety."
ITEM.category = "ZONA Weapons (9x19mm)"

ITEM.model = "models/cotz/zona/pl15_tan/w_pl15_tan.mdl"

ITEM.price = 3400
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 0.8
ITEM.bulletweight = 0.012

ITEM.class = "cw_cotz_zona_pl15_tan"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(0.50209, -205.0698, -0.85725),
	ang = Angle(0, 90, 0),
	fov = 2.676,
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
						["Model"] = "models/cotz/zona/pl15_tan/w_pl15_tan.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-6.344, 4.226, 3.488),
						["UniqueID"] = "4705416775",
						["Bone"] = "pelvis",
						["Name"] = "pl15_tan",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1820466745",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_pl15_tan@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2720261211",
	},
},
}
