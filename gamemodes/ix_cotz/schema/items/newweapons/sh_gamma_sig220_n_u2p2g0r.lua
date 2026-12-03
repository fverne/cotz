ITEM.name = "SIG P220 \"Stalker\" [Kit #1]"
ITEM.description = "SIG P220 \"Stalker\" [Kit #1], chambered for 9x19mm."
ITEM.longdesc = "Often considered the best out-of-the-box .45 caliber double-action pistol available, the P220 is known for accuracy that parallels that of competition handguns. An instant success, it has been adopted by the Swiss and Japanese SDF and many European police organizations. The \"Custom Nine\" has been fitted with a threaded barrel, tritium sights, laser designator and 19-round magazine, among other various internal modifications."
ITEM.category = "GAMMA Weapons (9x19mm)"

ITEM.model = "models/cotz/gamma/world/sig220_n_u2p2g0r.mdl"

ITEM.price = 6900
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 0.860
ITEM.bulletweight = 0.012

ITEM.class = "cw_cotz_gamma_sig220_n_u2p2g0r"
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
						["Angles"] = Angle(-16.447, -95.444, -31.473),
						["Model"] = "models/cotz/gamma/world/sig220_n_u2p2g0r.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-7.877, 6.181, 2.532),
						["UniqueID"] = "1394172933",
						["Bone"] = "pelvis",
						["Name"] = "sig220_n_u2p2g0r",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "5215661179",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_sig220_n_u2p2g0r@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3905320473",
	},
},
}
