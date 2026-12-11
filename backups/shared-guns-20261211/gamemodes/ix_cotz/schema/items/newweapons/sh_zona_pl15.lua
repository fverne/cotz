ITEM.name = "Lebedev PL-15 Pistol"
ITEM.description = "Lebedev PL-15 Pistol, chambered for 9x19MM."
ITEM.longdesc = "Russian self-loading pistol PL-15-01 chambered for 9x19 mm Parabellum. The difference between the pistol and its analogues is its ergonomics and balance, which correspond to the current ideas about human biomechanics. The automation calculation methods used during its creation contribute to a large shooting resource, and in combination with the applied ergonomics solutions, make the pistol comfortable in terms of recoil, toss after a shot and quick return to the aiming line. All this contributes to a quick re-shot and fast transfer of fire, and an ergonomic handle with a large angle of inclination makes it easier to shoot \"offhand\"."
ITEM.category = "ZONA Weapons (9x19mm)"

ITEM.model = "models/cotz/zona/pl15/w_pl15.mdl"

ITEM.price = 3600
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 0.8
ITEM.bulletweight = 0.012

ITEM.class = "cw_cotz_zona_pl15"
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
						["Model"] = "models/cotz/zona/pl15/w_pl15.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-6.344, 4.226, 3.488),
						["UniqueID"] = "4624033520",
						["Bone"] = "pelvis",
						["Name"] = "pl15",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1876160142",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_pl15@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2649896172",
	},
},
}
