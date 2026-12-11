ITEM.name = "SIG P220"
ITEM.description = "SIG P220, chambered for .45 ACP."
ITEM.longdesc = "The SIG-Sauer P220, manufactured in the late 1970s by J.P. Sauer & Son Company, is often considered the best out of the box .45 calibre double action pistol. An instant success, the P220 was adopted by the Swiss and Japanese SDF and by many European police organisations. This pistol also found its way into the US, first through the Browning Arms Company of Utah and since the 1980s, through the SIGARMS Company of New Hampshire."
ITEM.category = "ZONA Weapons (.45 ACP)"

ITEM.model = "models/cotz/zona/sig220/w_sig220.mdl"

ITEM.price = 6600
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 1.13
ITEM.bulletweight = 0.02071

ITEM.class = "cw_cotz_zona_sig220"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(1.41241, -204.80259, -0.38996),
	ang = Angle(0, 90, 0),
	fov = 3.102,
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
						["Model"] = "models/cotz/zona/sig220/w_sig220.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-6.741, 5.015, 2.905),
						["UniqueID"] = "3077103158",
						["Bone"] = "pelvis",
						["Name"] = "sig220",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3549443656",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_sig220@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4248169514",
	},
},
}
