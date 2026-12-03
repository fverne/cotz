ITEM.name = "Lebedev PL-15 9x19 pistol"
ITEM.description = "Lebedev PL-15 9x19 pistol, chambered for 9x19mm."
ITEM.longdesc = "A Russian recoil-operated, locked-breech, semi-automatic pistol, using a modified Browning cam-lock system adapted from the Browning Hi-Power pistol. Built for police and military use, the PL-15's key focus was on ergonomics and safety."
ITEM.category = "GAMMA Weapons (9x19mm)"

ITEM.model = "models/cotz/gamma/world/w_pl15_tan.mdl"

ITEM.price = 3400
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 0.800
ITEM.bulletweight = 0.012

ITEM.class = "cw_cotz_gamma_pl15_tan"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(1.88711, -206.61056, 0.11358),
	ang = Angle(0, 90, 0),
	fov = 2.672,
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
						["Model"] = "models/cotz/gamma/world/w_pl15_tan.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-7.709, 5.553, 2.745),
						["UniqueID"] = "4170492084",
						["Bone"] = "pelvis",
						["Name"] = "pl15_tan",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2354933962",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_pl15_tan@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1111995048",
	},
},
}
