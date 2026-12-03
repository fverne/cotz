ITEM.name = "Colt M45A1 .45 ACP"
ITEM.description = "Colt M45A1, chambered for .45 ACP."
ITEM.longdesc = "A modern variant of the M1911 and an improvement of the M45, this is the standard-issue side arm for the Force Recon Element of the United States Marine Corps' Marine Expeditionary Units since 1985. Compared to the M45, the improvements the M45A1 has is the dual recoil spring system that spreads out the recoil force of the .45 ACP round by lowering the peak force of the recoil pulse, the 3-dot red tritium night sights, a 5-inch national match barrel, ambidextrous safety, picatinny rail for the frame and a desert tan Cerakote finish. You wonder how the desert tan Ceratoke finish even fits in The Zone, but it might be a Mercenary's pride."
ITEM.category = "GAMMA Weapons (.45 ACP)"

ITEM.model = "models/cotz/gamma/world/w_m45a1.mdl"

ITEM.price = 6600
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 1.250
ITEM.bulletweight = 0.020714286

ITEM.class = "cw_cotz_gamma_m45a1"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(2.7829, -230.83261, 0.56205),
	ang = Angle(0, 90, 0),
	fov = 2.710,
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
						["Model"] = "models/cotz/gamma/world/w_m45a1.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-7.893, 6.268, 2.068),
						["UniqueID"] = "1006418920",
						["Bone"] = "pelvis",
						["Name"] = "m45a1",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4965356438",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_m45a1@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4124021236",
	},
},
}
