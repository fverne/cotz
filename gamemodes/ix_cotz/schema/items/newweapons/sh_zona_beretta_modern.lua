ITEM.name = "Beretta M9"
ITEM.description = "Beretta M9, chambered for 9x19MM."
ITEM.longdesc = "This is the US Armed Forces version of the Italian Beretta 92FS, made by manufacture demands from said faction. Since this is the pre-M9A1 version, the changes are few, but visibly the magazine is beveled, has a straight squared trigger guard, much bigger sights with tritium coating as well as a squared dust cover that's on the bottom-front of the frame. Since it is famous around Mercenaries, Freedom and some strange mentioned recent faction, it's safe to say that the way this \"semi-prototype\" got in The Zone is through Western armies' deserters and ex-PMCs."
ITEM.category = "ZONA Weapons (9x19mm)"

ITEM.model = "models/cotz/zona/beretta_modern/w_beretta_modern.mdl"

ITEM.price = 4800
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 0.95
ITEM.bulletweight = 0.012

ITEM.class = "cw_cotz_zona_beretta_modern"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(1.8299, -204.70645, -0.40499),
	ang = Angle(0, 90, 0),
	fov = 3.219,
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
						["Model"] = "models/cotz/zona/beretta_modern/w_beretta_modern.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-6.777, 5.431, 2.809),
						["UniqueID"] = "2541440180",
						["Bone"] = "pelvis",
						["Name"] = "beretta_modern",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4084647114",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_beretta_modern@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4786781864",
	},
},
}
