ITEM.name = "M1911 (Full Auto)"
ITEM.description = "M1911 fitted with a full-auto selector."
ITEM.longdesc = "The modified M1911 can fire a continuous string while the trigger is held. The selector retains the single-shot setting."
ITEM.category = "GAMMA Weapons (.45 ACP)"

ITEM.model = "models/cotz/gamma/world/w_colt1911.mdl"

ITEM.price = 6600
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 1.165
ITEM.bulletweight = 0.020714286

ITEM.class = "cw_cotz_gamma_colt1911_full_auto"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(2.72479, -247.87329, 0.58451),
	ang = Angle(0, 90, 0),
	fov = 2.752,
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
						["Model"] = "models/cotz/gamma/world/w_colt1911.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-8.163, 6.146, 1.955),
						["UniqueID"] = "2116374942",
						["Bone"] = "pelvis",
						["Name"] = "colt1911",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2189818605",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_colt1911_full_auto@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3525414154",
	},
},
}
