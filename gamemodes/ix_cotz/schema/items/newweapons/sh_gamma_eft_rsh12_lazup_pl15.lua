ITEM.name = "RSh-12 Shorty 12.7x55mm (Laser)"
ITEM.description = "RSh-12 Shorty (Laser), chambered for 12.7x55mm."
ITEM.longdesc = "A very heavy short-barrelled revolver with an oversized cylinder."
ITEM.category = "GAMMA Weapons (12.7x55mm)"

ITEM.model = "models/cotz/gamma/world/w_eft_rsh12_lazup_pl15.mdl"

ITEM.price = 19000
ITEM.width = 3
ITEM.height = 1
ITEM.unloadedweight = 2.0
ITEM.bulletweight = 0.044

ITEM.class = "cw_cotz_gamma_eft_rsh12_lazup_pl15"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(4.51219, -90.22428, 1.25997),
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
						["Model"] = "models/cotz/gamma/world/w_eft_rsh12_lazup_pl15.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-7.567, 7.506, 0.56),
						["UniqueID"] = "4838964428",
						["Bone"] = "pelvis",
						["Name"] = "eft_rsh12_lazup_pl15",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1149588658",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_eft_rsh12_lazup_pl15@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2585759440",
	},
},
}
