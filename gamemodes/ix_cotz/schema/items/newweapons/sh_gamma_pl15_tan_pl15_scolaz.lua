ITEM.name = "Lebedev PL-15 \"Bearcat\" [Kit #2]"
ITEM.description = "Lebedev PL-15 \"Bearcat\" [Kit #2], chambered for 9x19mm."
ITEM.longdesc = "A Russian recoil-operated, locked-breech, semi-automatic pistol, using a modified Browning cam-lock system adapted from the Browning Hi-Power pistol. Built for police and military use, the PL-15's key focus was on ergonomics and safety."
ITEM.category = "GAMMA Weapons (9x19mm)"

ITEM.model = "models/cotz/gamma/world/w_pl15_tan_pl15_scolaz.mdl"

ITEM.price = 4800
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 0.940
ITEM.bulletweight = 0.012

ITEM.class = "cw_cotz_gamma_pl15_tan_pl15_scolaz"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(2.96416, -197.802, 0.01955),
	ang = Angle(0, 90, 0),
	fov = 2.473,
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
						["Model"] = "models/cotz/gamma/world/w_pl15_tan_pl15_scolaz.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-7.815, 5.527, 2.53),
						["UniqueID"] = "2706650260",
						["Bone"] = "pelvis",
						["Name"] = "pl15_tan_pl15_scolaz",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3307003114",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_pl15_tan_pl15_scolaz@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4756809352",
	},
},
}
