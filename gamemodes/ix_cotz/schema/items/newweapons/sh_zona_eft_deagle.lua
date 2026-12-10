ITEM.name = "Desert Eagle"
ITEM.description = "Desert Eagle, chambered for .357 Magnum."
ITEM.longdesc = "Desert Eagle L6 is the modification of the .50 Action Express caliber sport-hunting pistol. This pistol is huge, heavy and not the most practical in operation, but at the same time it is an absolutely unique short-barreled weapon, which undoubtedly became a frequent visitor in video games for its brutal appearance and impressive size. The Desert Eagle did not win any military approval, but deservedly became one of the most famous pistols in the world. Manufactured by Magnum Research."
ITEM.category = "ZONA Weapons (.357 Magnum)"

ITEM.model = "models/cotz/zona/eft_deagle/w_eft_deagle.mdl"

ITEM.price = 9500
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 3.2
ITEM.bulletweight = 0.01615

ITEM.class = "cw_cotz_zona_eft_deagle"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(1.01473, -204.98099, -0.014),
	ang = Angle(0, 90, 0),
	fov = 2.863,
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
						["Model"] = "models/cotz/zona/eft_deagle/w_eft_deagle.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-6.827, 4.498, 2.667),
						["UniqueID"] = "4406503707",
						["Bone"] = "pelvis",
						["Name"] = "eft_deagle",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1657483621",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_eft_deagle@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2901996295",
	},
},
}
