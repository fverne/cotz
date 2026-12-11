ITEM.name = "Sig Sauer P220"
ITEM.description = "Sig Sauer P220, chambered for .45 ACP."
ITEM.longdesc = "Often considered the best out-of-the-box .45 caliber double-action pistol available, the P220 is known for accuracy that parallels that of competition handguns. An instant success, it has been adopted by the Swiss and Japanese SDF and many European police organizations."
ITEM.category = "ZONA Weapons (.45 ACP)"

ITEM.model = "models/cotz/zona/sig220_n/w_sig220_n.mdl"

ITEM.price = 6900
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 1.13
ITEM.bulletweight = 0.02071

ITEM.class = "cw_cotz_zona_sig220_n"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(0.95339, -205.04545, -0.35445),
	ang = Angle(0, 90, 0),
	fov = 2.584,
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
						["Model"] = "models/cotz/zona/sig220_n/w_sig220_n.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-6.595, 4.515, 2.931),
						["UniqueID"] = "2892666468",
						["Bone"] = "pelvis",
						["Name"] = "sig220_n",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3633282586",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_sig220_n@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4399154296",
	},
},
}
