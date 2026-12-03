ITEM.name = "Lebedev PL-15 (Laser) (Full-Auto)"
ITEM.description = "Lebedev PL-15 (Laser) fitted with a full-auto selector."
ITEM.longdesc = "The modified Lebedev PL-15 (Laser) can fire a continuous string while the trigger is held. The selector retains the single-shot setting."
ITEM.category = "GAMMA Weapons (9x19mm)"

ITEM.model = "models/cotz/gamma/world/w_pl15_lazup_pl15.mdl"

ITEM.price = 3400
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 0.98
ITEM.bulletweight = 0.012

ITEM.class = "cw_cotz_gamma_pl15_lazup_pl15_full_auto"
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
						["Model"] = "models/cotz/gamma/world/w_pl15_lazup_pl15.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-7.857, 6.158, 2.275),
						["UniqueID"] = "4108975370",
						["Bone"] = "pelvis",
						["Name"] = "pl15_lazup_pl15",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1337216090",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_pl15_lazup_pl15_full_auto@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2985207847",
	},
},
}
