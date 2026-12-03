ITEM.name = "TT-33 (Laser)"
ITEM.description = "TT-33 (Laser), chambered for 7.62x25mm."
ITEM.longdesc = "A Soviet, semi-automatic pistol developed as a service pistol for the Soviet military to replace the Nagant M1895 revolver. During its lifetime, many communist or Soviet bloc countries made variations of the TT-33 pistol until it was eventually replaced by the Makarov PM in 1952."
ITEM.category = "GAMMA Weapons (7.62x25mm)"

ITEM.model = "models/cotz/gamma/world/w_tt33_lazup_pl15.mdl"

ITEM.price = 800
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 0.854
ITEM.bulletweight = 0.010625

ITEM.class = "cw_cotz_gamma_tt33_lazup_pl15"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(1.94415, -204.48956, 0.49457),
	ang = Angle(0, 90, 0),
	fov = 2.735,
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
						["Model"] = "models/cotz/gamma/world/w_tt33_lazup_pl15.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-7.873, 5.493, 2.399),
						["UniqueID"] = "2413473335",
						["Bone"] = "pelvis",
						["Name"] = "tt33_lazup_pl15",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4087309897",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_tt33_lazup_pl15@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4999978027",
	},
},
}
