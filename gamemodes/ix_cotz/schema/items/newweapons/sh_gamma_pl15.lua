ITEM.name = "Lebedev PL-15"
ITEM.description = "Lebedev PL-15, chambered for 9x19mm."
ITEM.longdesc = "A Russian recoil-operated, locked-breech, semi-automatic pistol, using a modified Browning cam-lock system adapted from the Browning Hi-Power pistol. Built for police and military use, the PL-15's key focus was on ergonomics and safety."
ITEM.category = "GAMMA Weapons (9x19mm)"

ITEM.model = "models/cotz/gamma/world/w_pl15.mdl"

ITEM.price = 3400
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 0.800
ITEM.bulletweight = 0.012

ITEM.class = "cw_cotz_gamma_pl15"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(2.69978, -208.03383, 0.1678),
	ang = Angle(0, 90, 0),
	fov = 2.414,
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
						["Model"] = "models/cotz/gamma/world/w_pl15.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-7.689, 5.525, 2.786),
						["UniqueID"] = "5226118767",
						["Bone"] = "pelvis",
						["Name"] = "pl15",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1400428049",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_pl15@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2102070387",
	},
},
}
