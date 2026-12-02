ITEM.name = "RSh-12 Shorty 12.7x55mm (Laser)"
ITEM.description = "RSh-12 Shorty (Laser), chambered for 12.7x55mm."
ITEM.longdesc = "A very heavy short-barrelled revolver with an oversized cylinder."
ITEM.category = "GAMMA Weapons (Extra Ports)"

ITEM.model = "models/cotz/gamma/world/eft_rsh12_lazup_pl15.mdl"

ITEM.price = 19000
ITEM.width = 3
ITEM.height = 1
ITEM.unloadedweight = 2.26
ITEM.bulletweight = 0.04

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
						["Angles"] = Angle(-16.447, -95.444, -31.473),
						["Model"] = "models/cotz/gamma/world/eft_rsh12_lazup_pl15.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-7.755, 7.556, 0.529),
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
