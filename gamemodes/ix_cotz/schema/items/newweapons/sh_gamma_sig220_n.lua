ITEM.name = "SIG P220 (Pattern N)"
ITEM.description = "SIG P220 (Pattern N), chambered for .45 ACP."
ITEM.longdesc = "Often considered the best out-of-the-box .45 caliber double-action pistol available, the P220 is known for accuracy that parallels that of competition handguns. An instant success, it has been adopted by the Swiss and Japanese SDF and many European police organizations."
ITEM.category = "GAMMA Weapons (.45 ACP)"

ITEM.model = "models/cotz/gamma/world/sig220_n.mdl"

ITEM.price = 6900
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 1.13
ITEM.bulletweight = 0.020714286

ITEM.class = "cw_cotz_gamma_sig220_n"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(2.40342, -241.25288, 0.60712),
	ang = Angle(0, 90, 0),
	fov = 2.445,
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
						["Model"] = "models/cotz/gamma/world/sig220_n.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-8.252, 5.848, 2.056),
						["UniqueID"] = "1283786903",
						["Bone"] = "pelvis",
						["Name"] = "sig220_n",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "5241573609",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_sig220_n@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3864646283",
	},
},
}
