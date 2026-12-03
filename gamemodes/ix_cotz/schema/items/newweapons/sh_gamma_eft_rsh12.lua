ITEM.name = "RSh-12 Shorty 12.7x55mm"
ITEM.description = "RSh-12 Shorty, chambered for 12.7x55mm."
ITEM.longdesc = "A very heavy short-barrelled revolver with an oversized cylinder."
ITEM.category = "GAMMA Weapons (12.7x55mm)"

ITEM.model = "models/cotz/gamma/world/w_eft_rsh12.mdl"

ITEM.price = 19000
ITEM.width = 3
ITEM.height = 1
ITEM.unloadedweight = 2.0
ITEM.bulletweight = 0.044

ITEM.class = "cw_cotz_gamma_eft_rsh12"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(4.51581, -90.22384, 1.25612),
	ang = Angle(0, 90, 0),
	fov = 9.283,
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
						["Angles"] = Angle(-21.645, -95.326, -30.628),
						["Model"] = "models/cotz/gamma/world/w_eft_rsh12.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-7.565, 7.51, 0.562),
						["UniqueID"] = "1730516693",
						["Bone"] = "pelvis",
						["Name"] = "eft_rsh12",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4350312107",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_eft_rsh12@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3447375049",
	},
},
}
