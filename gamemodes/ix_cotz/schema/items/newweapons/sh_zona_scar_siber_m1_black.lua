ITEM.name = "FN SCAR-H Tactical Black"
ITEM.description = "FN SCAR-H Tactical Black, chambered for 7.62x51MM."
ITEM.longdesc = "The Special Operations Forces Combat Assault Rifle (SCAR) is a modular rifle made by FN Herstal for SOCOM to satisfy the requirements of the SCAR competition. This family of rifle consist of two types, the SCAR-H and SCAR-L. The SCAR-H (Heavy) is chambered in 7.62x51mm NATO cartridge."
ITEM.category = "ZONA Weapons (7.62x51mm)"

ITEM.model = "models/cotz/zona/scar_siber_m1_black/w_scar_siber_m1_black.mdl"

ITEM.price = 40000
ITEM.width = 5
ITEM.height = 1
ITEM.unloadedweight = 3.68
ITEM.bulletweight = 0.02533

ITEM.class = "cw_cotz_zona_scar_siber_m1_black"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(-7.65933, -205.47334, -1.53646),
	ang = Angle(0, 90, 0),
	fov = 11.608,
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
						["Model"] = "models/cotz/zona/scar_siber_m1_black/w_scar_siber_m1_black.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-2.617, -3.857, -7.26),
						["UniqueID"] = "3632885718",
						["Bone"] = "spine 2",
						["Name"] = "scar_siber_m1_black",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2893064104",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_scar_siber_m1_black@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1649827274",
	},
},
}
