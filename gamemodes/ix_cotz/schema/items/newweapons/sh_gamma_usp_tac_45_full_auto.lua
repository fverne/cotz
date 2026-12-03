ITEM.name = "HK USP Tactical .45 ACP (45) (Full-Auto)"
ITEM.description = "HK USP Tactical .45 ACP (45) fitted with a full-auto selector."
ITEM.longdesc = "The modified HK USP Tactical .45 ACP (45) can fire a continuous string while the trigger is held. The selector retains the single-shot setting."
ITEM.category = "GAMMA Weapons (.45 ACP)"

ITEM.model = "models/cotz/gamma/world/usp_tac_45.mdl"

ITEM.price = 7400
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 1.05
ITEM.bulletweight = 0.020714286

ITEM.class = "cw_cotz_gamma_usp_tac_45_full_auto"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(2.6831, -243.86093, 0.62222),
	ang = Angle(0, 90, 0),
	fov = 2.624,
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
						["Model"] = "models/cotz/gamma/world/usp_tac_45.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-8.281, 6.124, 1.992),
						["UniqueID"] = "329590845",
						["Bone"] = "pelvis",
						["Name"] = "usp_tac_45",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1889886246",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_usp_tac_45_full_auto@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3190690588",
	},
},
}
