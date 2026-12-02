ITEM.name = "Lebedev PL-15 (Laser)"
ITEM.description = "Lebedev PL-15 (Laser), chambered for 9x19mm."
ITEM.longdesc = "A Russian recoil-operated, locked-breech, semi-automatic pistol, using a modified Browning cam-lock system adapted from the Browning Hi-Power pistol. Built for police and military use, the PL-15's key focus was on ergonomics and safety."
ITEM.category = "GAMMA Weapons (Extra Ports)"

ITEM.model = "models/cotz/gamma/world/pl15_lazup_pl15.mdl"

ITEM.price = 3400
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 0.95
ITEM.bulletweight = 0.008

ITEM.class = "cw_cotz_gamma_pl15_lazup_pl15"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(2.67411, -205.73822, 0.15388),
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
						["Angles"] = Angle(-16.447, -95.444, -31.473),
						["Model"] = "models/cotz/gamma/world/pl15_lazup_pl15.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-7.857, 6.158, 2.275),
						["UniqueID"] = "2091774319",
						["Bone"] = "pelvis",
						["Name"] = "pl15_lazup_pl15",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3905104145",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_pl15_lazup_pl15@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "5215673203",
	},
},
}
