ITEM.name = "Lebedev PL-15 \"Tactic\" (TAN)"
ITEM.description = "Lebedev PL-15 \"Tactic\" (TAN), chambered for 9x19MM."
ITEM.longdesc = "Russian self-loading pistol PL-15-01 chambered for 9x19 mm Parabellum. The difference between the pistol and its analogues is its ergonomics and balance, which correspond to the current ideas about human biomechanics. The automation calculation methods used during its creation contribute to a large shooting resource, and in combination with the applied ergonomics solutions, make the pistol comfortable in terms of recoil, toss after a shot and quick return to the aiming line. All this contributes to a quick re-shot and fast transfer of fire, and an ergonomic handle with a large angle of inclination makes it easier to shoot \"offhand\"."
ITEM.category = "ZONA Weapons (9x19mm)"

ITEM.model = "models/cotz/gamma/world/w_pl15_tan_pl15_scolaz.mdl"

ITEM.price = 3600
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 0.94
ITEM.bulletweight = 0.012

ITEM.class = "cw_cotz_gamma_pl15_tan_pl15_scolaz"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(1.93257, -203.94122, 0.34989),
	ang = Angle(0, 90, 0),
	fov = 3.153,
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
						["Model"] = "models/cotz/gamma/world/w_pl15_tan_pl15_scolaz.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-7.815, 5.522, 2.531),
						["UniqueID"] = "2913831917",
						["Bone"] = "pelvis",
						["Name"] = "pl15_tan_pl15_scolaz",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3653534611",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_pl15_tan_pl15_scolaz@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4360159729",
	},
},
}
