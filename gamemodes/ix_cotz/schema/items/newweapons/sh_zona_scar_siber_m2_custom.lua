ITEM.name = "FN SCAR-H Specialist Operator"
ITEM.description = "FN SCAR-H Specialist Operator, chambered for 7.62x51MM."
ITEM.longdesc = "The Special Operations Forces Combat Assault Rifle (SCAR) is a modular rifle made by FN Herstal for SOCOM to satisfy the requirements of the SCAR competition. This family of rifle consist of two types, the SCAR-H and SCAR-L. The SCAR-H (Heavy) is chambered in 7.62x51mm NATO cartridge."
ITEM.category = "ZONA Weapons (7.62x51mm)"

ITEM.model = "models/cotz/zona/scar_siber_m2_custom/w_scar_siber_m2_custom.mdl"

ITEM.price = 40000
ITEM.width = 5
ITEM.height = 1
ITEM.unloadedweight = 4.7
ITEM.bulletweight = 0.02533

ITEM.class = "cw_cotz_zona_scar_siber_m2_custom"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(-11.00661, -205.77049, -1.08231),
	ang = Angle(0, 90, 0),
	fov = 12.408,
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
						["Model"] = "models/cotz/zona/scar_siber_m2_custom/w_scar_siber_m2_custom.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-5.997, -3.595, -7.185),
						["UniqueID"] = "2210086143",
						["Bone"] = "spine 2",
						["Name"] = "scar_siber_m2_custom",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3753235585",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_scar_siber_m2_custom@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "5067771619",
	},
},
}
