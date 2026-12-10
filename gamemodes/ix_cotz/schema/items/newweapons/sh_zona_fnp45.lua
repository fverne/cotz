ITEM.name = "FNP-45"
ITEM.description = "FNP-45, chambered for .45 ACP."
ITEM.longdesc = "A recoil-operated, polymer-framed pistol that provides good accuracy, outstanding reliability and versatility in a weapon that is comfortable to handle. Created as a homage to John Browning of the M1911 in .45 ACP, it offers an impressive amount of ambidextrous features, even when compared to modern pistols."
ITEM.category = "ZONA Weapons (.45 ACP)"

ITEM.model = "models/cotz/zona/fnp45/w_fnp45.mdl"

ITEM.price = 7600
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 0.941
ITEM.bulletweight = 0.02071

ITEM.class = "cw_cotz_zona_fnp45"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(0.44089, -204.72593, -0.1176),
	ang = Angle(0, 90, 0),
	fov = 5.448,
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
						["Model"] = "models/cotz/zona/fnp45/w_fnp45.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-7.035, 4.063, 3.082),
						["UniqueID"] = "3422838825",
						["Bone"] = "pelvis",
						["Name"] = "fnp45",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3085809751",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_fnp45@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1708616245",
	},
},
}
