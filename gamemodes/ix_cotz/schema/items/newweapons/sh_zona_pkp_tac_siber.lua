ITEM.name = "PKP Pecheneg Tactical"
ITEM.description = "PKP Pecheneg Tactical, chambered for 7.62x54MMR."
ITEM.longdesc = "A lighter and improved modification of the PKP machine gun. Thanks to the short barrel, the model has improved ergonomics, which makes it more suitable for fighting in urban areas. The model has angled foregrip installed for better recoil control. In the Zone it is used mainly by the military (special forces) and Mercenaries."
ITEM.category = "ZONA Weapons (7.62x54mmR)"

ITEM.model = "models/cotz/zona/pkp_tac_siber/w_pkp_tac_siber.mdl"

ITEM.price = 50000
ITEM.width = 6
ITEM.height = 2
ITEM.unloadedweight = 7
ITEM.bulletweight = 0.036

ITEM.class = "cw_cotz_zona_pkp_tac_siber"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(12.13335, -205.66571, -0.08664),
	ang = Angle(0, 90, 0),
	fov = 10.571,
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
						["Angles"] = Angle(6.327, -179.251, -178.795),
						["Model"] = "models/cotz/zona/pkp_tac_siber/w_pkp_tac_siber.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(16.78, -3.36, -2.649),
						["UniqueID"] = "4195004074",
						["Bone"] = "spine 2",
						["Name"] = "pkp_tac_siber",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2381276884",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_pkp_tac_siber@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1070963894",
	},
},
}
