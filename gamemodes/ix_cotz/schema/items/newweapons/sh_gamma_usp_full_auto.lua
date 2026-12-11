ITEM.name = "HK MK23 (Full Auto)"
ITEM.description = "HK MK23 fitted with a full-auto selector."
ITEM.longdesc = "The modified HK MK23 can fire a continuous string while the trigger is held. The selector retains the single-shot setting."
ITEM.category = "GAMMA Weapons (.45 ACP)"

ITEM.model = "models/cotz/gamma/world/w_usp.mdl"

ITEM.price = 7400
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 1.3
ITEM.bulletweight = 0.020714286

ITEM.class = "cw_cotz_gamma_usp_full_auto"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(2.41272, -195.9832, 0.70077),
	ang = Angle(0, 90, 0),
	fov = 2.895,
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
						["Model"] = "models/cotz/gamma/world/w_usp.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-8.078, 5.777, 1.843),
						["UniqueID"] = "1281257306",
						["Bone"] = "pelvis",
						["Name"] = "usp",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2260806401",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_usp_full_auto@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "19429239",
	},
},
}
