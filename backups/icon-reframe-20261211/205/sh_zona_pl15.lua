ITEM.name = "Lebedev PL-15 Pistol"
ITEM.description = "Lebedev PL-15 Pistol, chambered for 9x19MM."
ITEM.longdesc = "Russian self-loading pistol PL-15-01 chambered for 9x19 mm Parabellum. The difference between the pistol and its analogues is its ergonomics and balance, which correspond to the current ideas about human biomechanics. The automation calculation methods used during its creation contribute to a large shooting resource, and in combination with the applied ergonomics solutions, make the pistol comfortable in terms of recoil, toss after a shot and quick return to the aiming line. All this contributes to a quick re-shot and fast transfer of fire, and an ergonomic handle with a large angle of inclination makes it easier to shoot \"offhand\"."
ITEM.category = "ZONA Weapons (9x19mm)"

ITEM.model = "models/cotz/gamma/world/w_pl15.mdl"

ITEM.price = 3600
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 0.8
ITEM.bulletweight = 0.012

ITEM.class = "cw_cotz_gamma_pl15"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(2.66999, -205.7382, 0.16595),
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
						["Model"] = "models/cotz/gamma/world/w_pl15.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-7.864, 6.152, 2.267),
						["UniqueID"] = "1592054788",
						["Bone"] = "pelvis",
						["Name"] = "pl15",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3259796944",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_pl15@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "738024302",
	},
},
}
