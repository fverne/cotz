ITEM.name = "Lebedev PL-15 \"Bearcat\" [Kit #1] (Full-Auto)"
ITEM.description = "Lebedev PL-15 \"Bearcat\" [Kit #1] fitted with a full-auto selector."
ITEM.longdesc = "The modified Lebedev PL-15 \"Bearcat\" [Kit #1] can fire a continuous string while the trigger is held. The selector retains the single-shot setting."
ITEM.category = "GAMMA Weapons (9x19mm)"

ITEM.model = "models/cotz/gamma/world/w_pl15_pl15_scolaz.mdl"

ITEM.price = 4800
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 1.03
ITEM.bulletweight = 0.012

ITEM.class = "cw_cotz_gamma_pl15_pl15_scolaz_full_auto"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(2.58174, -205.73994, 0.16607),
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
						["Model"] = "models/cotz/gamma/world/w_pl15_pl15_scolaz.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-7.87, 6.067, 2.291),
						["UniqueID"] = "3837033674",
						["Bone"] = "pelvis",
						["Name"] = "pl15_pl15_scolaz",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3243267531",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_pl15_pl15_scolaz_full_auto@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "254794592",
	},
},
}
