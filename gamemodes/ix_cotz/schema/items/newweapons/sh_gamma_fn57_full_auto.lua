ITEM.name = "FN Five-seveN (Full Auto)"
ITEM.description = "FN Five-seveN fitted with a full-auto selector."
ITEM.longdesc = "The modified FN Five-seveN can fire a continuous string while the trigger is held. The selector retains the single-shot setting."
ITEM.category = "GAMMA Weapons (5.7x28mm)"

ITEM.model = "models/cotz/zona/fn57/w_fn57.mdl"

ITEM.price = 17500
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 0.7
ITEM.bulletweight = 0.0045

ITEM.class = "cw_cotz_gamma_fn57_full_auto"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(2.62684, -204.80458, -0.2294),
	ang = Angle(0, 90, 0),
	fov = 3.147,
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
						["Model"] = "models/cotz/zona/fn57/w_fn57.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-6.72, 6.095, 2.328),
						["UniqueID"] = "4482425866",
						["Bone"] = "pelvis",
						["Name"] = "fn57",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1598401652",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_fn57_full_auto@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2975823382",
	},
},
}
