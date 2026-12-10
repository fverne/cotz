ITEM.name = "RSH-12 Revolver"
ITEM.description = "RSH-12 Revolver, chambered for 12.7x55mm."
ITEM.longdesc = "A very heavy short-barrelled revolver with an oversized cylinder."
ITEM.category = "ZONA Weapons (12.7x55mm)"

ITEM.model = "models/cotz/zona/eft_rsh12/w_eft_rsh12.mdl"

ITEM.price = 19000
ITEM.width = 3
ITEM.height = 1
ITEM.unloadedweight = 2.2
ITEM.bulletweight = 0.075

ITEM.class = "cw_cotz_zona_eft_rsh12"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(-3.16628, -207.28611, -6.58843),
	ang = Angle(0, 90, 0),
	fov = 4.411,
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
						["Model"] = "models/cotz/zona/eft_rsh12/w_eft_rsh12.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-1.725, 1.78, 8.376),
						["UniqueID"] = "1257837697",
						["Bone"] = "pelvis",
						["Name"] = "eft_rsh12",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4815060223",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_eft_rsh12@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4037428893",
	},
},
}
