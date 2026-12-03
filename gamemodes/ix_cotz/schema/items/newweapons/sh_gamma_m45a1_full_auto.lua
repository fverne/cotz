ITEM.name = "Colt M45A1 .45 ACP (Full-Auto)"
ITEM.description = "Colt M45A1 .45 ACP fitted with a full-auto selector."
ITEM.longdesc = "The modified Colt M45A1 .45 ACP can fire a continuous string while the trigger is held. The selector retains the single-shot setting."
ITEM.category = "GAMMA Weapons (.45 ACP)"

ITEM.model = "models/cotz/gamma/world/w_m45a1.mdl"

ITEM.price = 6600
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 1.34
ITEM.bulletweight = 0.020714286

ITEM.class = "cw_cotz_gamma_m45a1_full_auto"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(2.7829, -230.83261, 0.56205),
	ang = Angle(0, 90, 0),
	fov = 2.710,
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
						["Model"] = "models/cotz/gamma/world/w_m45a1.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-8.082, 6.188, 1.919),
						["UniqueID"] = "928082499",
						["Bone"] = "pelvis",
						["Name"] = "m45a1",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2636042029",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_m45a1_full_auto@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1320005577",
	},
},
}
