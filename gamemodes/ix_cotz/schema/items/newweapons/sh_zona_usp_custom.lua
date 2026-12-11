ITEM.name = "USP45 Compact"
ITEM.description = "USP45 Compact, chambered for .45 ACP."
ITEM.longdesc = "The ultimate classic favourite of every veteran in The Zone be him of any faction. Using a caliber fit for short-range combat, easy to conceal, very reliable and barely any weight for 8 rounds, one can easily use this instead of the average USP."
ITEM.category = "ZONA Weapons (.45 ACP)"

ITEM.model = "models/cotz/zona/usp_custom/w_usp_custom.mdl"

ITEM.price = 6600
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 0.77
ITEM.bulletweight = 0.02071

ITEM.class = "cw_cotz_zona_usp_custom"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(2.50351, -204.81448, -0.25268),
	ang = Angle(0, 90, 0),
	fov = 3.227,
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
						["Model"] = "models/cotz/zona/usp_custom/w_usp_custom.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-6.709, 5.985, 2.389),
						["UniqueID"] = "3457715963",
						["Bone"] = "pelvis",
						["Name"] = "usp_custom",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3118564997",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_usp_custom@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1673772263",
	},
},
}
