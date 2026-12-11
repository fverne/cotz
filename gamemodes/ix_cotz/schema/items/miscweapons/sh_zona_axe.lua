ITEM.name = "Axe"
ITEM.description = "Axe, a melee weapon."
ITEM.longdesc = "Most commonly employed by firefighters, this heavy axe is often used by stalkers for felling trees, or, like all great things, repurposed for hacking apart one's enemies, living or dead. Thus, it can serve as a formidable weapon in the hands of a skilled stalker."
ITEM.category = "ZONA Weapons (Melee)"

ITEM.model = "models/cotz/zona/axe/w_axe.mdl"

ITEM.price = 550
ITEM.width = 2
ITEM.height = 1
ITEM.weight = 0.95

ITEM.class = "cw_cotz_zona_axe"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canAttach = false
ITEM.canRepair = false

ITEM.iconCam = {
	pos = Vector(-17.12412, -205.17726, 2.89597),
	ang = Angle(0, 90, 0),
	fov = 6.475,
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
						["Model"] = "models/cotz/zona/axe/w_axe.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-4.476, 3.705, 21.082),
						["UniqueID"] = "4525868286",
						["Bone"] = "chest",
						["Name"] = "axe",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2041433216",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_axe@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2753042146",
	},
},
}
