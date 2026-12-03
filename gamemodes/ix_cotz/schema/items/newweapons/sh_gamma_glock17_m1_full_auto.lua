ITEM.name = "Glock 17 \"Bruder\" (Full-Auto)"
ITEM.description = "Glock 17 \"Bruder\" fitted with a full-auto selector."
ITEM.longdesc = "The modified Glock 17 \"Bruder\" can fire a continuous string while the trigger is held. The selector retains the single-shot setting."
ITEM.category = "GAMMA Weapons (9x19mm)"

ITEM.model = "models/cotz/gamma/world/w_glock17_m1.mdl"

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
	pos = Vector(1.61163, -203.74102, 0.83113),
	ang = Angle(0, 90, 0),
	fov = 2.908,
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
						["Model"] = "models/cotz/gamma/world/w_glock17_m1.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-7.997, 5.106, 2.432),
						["UniqueID"] = "1210714221",
						["Bone"] = "pelvis",
						["Name"] = "glock17_m1",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4251382080",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_glock17_m1_full_auto@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1751880594",
	},
},
}
