ITEM.name = "Welrod MK.2"
ITEM.description = "Welrod MK.2, chambered for .45 ACP."
ITEM.longdesc = "The Welrod MK.2, now chambered in .45 ACP, retains its iconic integrally suppressed design and compact profile, offering a discreet and effective firearm for specialized operations. The .45 ACP variant enhances the pistol's stopping power, making it even more suitable for close-range engagements. The pistol's simplicity, reliability, and near-silent operation make it an ideal choice for clandestine missions where stealth and precision are paramount."
ITEM.category = "ZONA Weapons (.45 ACP)"

ITEM.model = "models/cotz/zona/welrod/w_welrod.mdl"

ITEM.price = 6600
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 0.95
ITEM.bulletweight = 0.02071

ITEM.class = "cw_cotz_zona_welrod"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(3.74833, -205.00008, -0.96602),
	ang = Angle(0, 90, 0),
	fov = 4.569,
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
						["Model"] = "models/cotz/zona/welrod/w_welrod.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-6.064, 7.279, 2.411),
						["UniqueID"] = "2293512397",
						["Bone"] = "pelvis",
						["Name"] = "welrod",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3703365811",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_welrod@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "5148975825",
	},
},
}
