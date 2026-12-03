ITEM.name = "Lebedev PL-15 9x19 pistol (Full-Auto)"
ITEM.description = "Lebedev PL-15 9x19 pistol fitted with a full-auto selector."
ITEM.longdesc = "The modified Lebedev PL-15 9x19 pistol can fire a continuous string while the trigger is held. The selector retains the single-shot setting."
ITEM.category = "GAMMA Weapons (9x19mm)"

ITEM.model = "models/cotz/gamma/world/w_pl15_tan.mdl"

ITEM.price = 3400
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 0.89
ITEM.bulletweight = 0.012

ITEM.class = "cw_cotz_gamma_pl15_tan_full_auto"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(1.88711, -206.61056, 0.11358),
	ang = Angle(0, 90, 0),
	fov = 2.672,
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
						["Model"] = "models/cotz/gamma/world/w_pl15_tan.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-7.899, 5.413, 2.527),
						["UniqueID"] = "1986582359",
						["Bone"] = "pelvis",
						["Name"] = "pl15_tan",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3578360790",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_pl15_tan_full_auto@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1947416160",
	},
},
}
