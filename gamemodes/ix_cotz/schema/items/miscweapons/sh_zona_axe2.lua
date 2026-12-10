ITEM.name = "Fire axe"
ITEM.description = "Fire axe, a melee weapon."
ITEM.longdesc = "Most commonly employed by firefighters, this heavy axe is often used by stalkers for felling trees, or, like all great things, repurposed for hacking apart one's enemies, living or dead. Thus, it can serve as a formidable weapon in the hands of a skilled stalker."
ITEM.category = "ZONA Weapons (Melee)"

ITEM.model = "models/cotz/zona/axe2/w_axe2.mdl"

ITEM.price = 550
ITEM.width = 2
ITEM.height = 1
ITEM.weight = 0.95

ITEM.class = "cw_cotz_zona_axe2"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canAttach = false
ITEM.canRepair = false

ITEM.iconCam = {
	pos = Vector(-17.12412, -205.16515, 1.57953),
	ang = Angle(0, 90, 0),
	fov = 6.556,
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
						["Angles"] = Angle(-84.225, -1.31, -85.724),
						["Model"] = "models/cotz/zona/axe2/w_axe2.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-4.556, 5.019, 21.093),
						["UniqueID"] = "5119422697",
						["Bone"] = "chest",
						["Name"] = "axe2",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1431103639",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_axe2@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2339838709",
	},
},
}
