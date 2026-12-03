ITEM.name = "SIG P220 \"Stalker\" [Kit #2]"
ITEM.description = "SIG P220 \"Stalker\" [Kit #2], chambered for 9x19mm."
ITEM.longdesc = "Often considered the best out-of-the-box .45 caliber double-action pistol available, the P220 is known for accuracy that parallels that of competition handguns. An instant success, it has been adopted by the Swiss and Japanese SDF and many European police organizations."
ITEM.category = "GAMMA Weapons (9x19mm)"

ITEM.model = "models/cotz/gamma/world/w_sig220_u2p2g0r.mdl"

ITEM.price = 6900
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 0.860
ITEM.bulletweight = 0.012

ITEM.class = "cw_cotz_gamma_sig220_u2p2g0r"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(2.62098, -243.15658, -0.04959),
	ang = Angle(0, 90, 0),
	fov = 2.767,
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
						["Model"] = "models/cotz/gamma/world/w_sig220_u2p2g0r.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-7.692, 6.319, 2.68),
						["UniqueID"] = "1373483039",
						["Bone"] = "pelvis",
						["Name"] = "sig220_u2p2g0r",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "5202274401",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_sig220_u2p2g0r@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3887241731",
	},
},
}
