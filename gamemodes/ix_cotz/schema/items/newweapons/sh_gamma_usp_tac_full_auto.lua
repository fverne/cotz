ITEM.name = "HK USP Tactical (9x19mm, Full Auto)"
ITEM.description = "HK USP Tactical in 9x19mm with a full-auto selector."
ITEM.longdesc = "The selector retains the single-shot setting alongside full auto. The extended magazine projects below the grip."
ITEM.category = "GAMMA Weapons (9x19mm)"

ITEM.model = "models/cotz/gamma/world/w_usp_tac.mdl"

ITEM.price = 7400
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 1.05
ITEM.bulletweight = 0.012

ITEM.class = "cw_cotz_gamma_usp_tac_full_auto"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(2.68329, -243.86093, 0.62223),
	ang = Angle(0, 90, 0),
	fov = 2.735,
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
						["Model"] = "models/cotz/gamma/world/w_usp_tac.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-8.281, 6.124, 1.992),
						["UniqueID"] = "2652481556",
						["Bone"] = "pelvis",
						["Name"] = "usp_tac",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "984511834",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_usp_tac_full_auto@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "148183127",
	},
},
}
