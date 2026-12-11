ITEM.name = "FN SCAR-H Tactical"
ITEM.description = "FN SCAR-H Tactical, chambered for 7.62x51MM."
ITEM.longdesc = "The Special Operations Forces Combat Assault Rifle (SCAR) is a modular rifle made by FN Herstal for SOCOM to satisfy the requirements of the SCAR competition. This family of rifle consist of two types, the SCAR-H and SCAR-L. The SCAR-H (Heavy) is chambered in 7.62x51mm NATO cartridge."
ITEM.category = "ZONA Weapons (7.62x51mm)"

ITEM.model = "models/cotz/zona/scar_siber_m1/w_scar_siber_m1.mdl"

ITEM.price = 40000
ITEM.width = 5
ITEM.height = 1
ITEM.unloadedweight = 3.6
ITEM.bulletweight = 0.02533

ITEM.class = "cw_cotz_zona_scar_siber_m1"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(-7.58481, -205.46308, -1.50827),
	ang = Angle(0, 90, 0),
	fov = 11.605,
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
						["Model"] = "models/cotz/zona/scar_siber_m1/w_scar_siber_m1.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-2.546, -3.866, -7.225),
						["UniqueID"] = "1095138107",
						["Bone"] = "spine 2",
						["Name"] = "scar_siber_m1",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4918580037",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_scar_siber_m1@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4221128999",
	},
},
}
