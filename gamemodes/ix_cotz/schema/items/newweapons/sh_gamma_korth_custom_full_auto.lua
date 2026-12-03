ITEM.name = "Kimber Rapide .45 ACP (Full-Auto)"
ITEM.description = "Kimber Rapide .45 ACP fitted with a full-auto selector."
ITEM.longdesc = "The modified Kimber Rapide .45 ACP can fire a continuous string while the trigger is held. The selector retains the single-shot setting."
ITEM.category = "GAMMA Weapons (.45 ACP)"

ITEM.model = "models/cotz/gamma/world/w_korth_custom.mdl"

ITEM.price = 6600
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 1.51
ITEM.bulletweight = 0.020714286

ITEM.class = "cw_cotz_gamma_korth_custom_full_auto"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(3.04229, -266.66198, 0.47306),
	ang = Angle(0, 90, 0),
	fov = 2.715,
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
						["Model"] = "models/cotz/gamma/world/w_korth_custom.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-8.155, 6.492, 2.005),
						["UniqueID"] = "38977038",
						["Bone"] = "pelvis",
						["Name"] = "korth_custom",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2541063491",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_korth_custom_full_auto@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3516142041",
	},
},
}
