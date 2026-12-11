ITEM.name = "Glock 17 \"Bruder\" (Full Auto)"
ITEM.description = "Glock 17 \"Bruder\" fitted with a full-auto selector."
ITEM.longdesc = "The modified Glock 17 \"Bruder\" can fire a continuous string while the trigger is held. The selector retains the single-shot setting."
ITEM.category = "GAMMA Weapons (9x19mm)"

ITEM.model = "models/cotz/zona/glock17_m1/w_glock17_m1.mdl"

ITEM.price = 4800
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 0.79
ITEM.bulletweight = 0.012

ITEM.class = "cw_cotz_gamma_glock17_m1_full_auto"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(0.77126, -204.99336, -0.23686),
	ang = Angle(0, 90, 0),
	fov = 2.987,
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
						["Model"] = "models/cotz/zona/glock17_m1/w_glock17_m1.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-7.002, 4.187, 2.506),
						["UniqueID"] = "1533560339",
						["Bone"] = "pelvis",
						["Name"] = "glock17_m1",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "5092986477",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_glock17_m1_full_auto@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3778221071",
	},
},
}
