ITEM.name = "Colt M45A1"
ITEM.description = "Colt M45A1, chambered for .45 ACP."
ITEM.longdesc = "A modern variant of the M1911 and an improvement of the M45, this is the standard-issue side arm for the Force Recon Element of the United States Marine Corps' Marine Expeditionary Units since 1985. Compared to the M45, the improvements the M45A1 has is the dual recoil spring system that spreads out the recoil force of the .45 ACP round by lowering the peak force of the recoil pulse, the 3-dot red tritium night sights, a 5-inch national match barrel, ambidextrous safety, picatinny rail for the frame and a desert tan Cerakote finish. You wonder how the desert tan Ceratoke finish even fits in The Zone, but it might be a Mercenary's pride."
ITEM.category = "ZONA Weapons (.45 ACP)"

ITEM.model = "models/cotz/zona/colt1911_merc/w_colt1911_merc.mdl"

ITEM.price = 6600
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 1.133
ITEM.bulletweight = 0.02071

ITEM.class = "cw_cotz_zona_colt1911_merc"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(0.52102, -204.80172, -0.69033),
	ang = Angle(0, 90, 0),
	fov = 4.265,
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
						["Model"] = "models/cotz/zona/colt1911_merc/w_colt1911_merc.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-6.657, 4.271, 3.475),
						["UniqueID"] = "4644751225",
						["Bone"] = "pelvis",
						["Name"] = "colt1911_merc",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1889521415",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_colt1911_merc@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2667976037",
	},
},
}
