ITEM.name = "Remington 700 Modular Rifle System"
ITEM.description = "Remington 700 Modular Rifle System, chambered for 7.62x51MM."
ITEM.longdesc = "The Remington Model 700 is a series of bolt-action centerfire rifles manufactured by Remington Arms since 1962. This model has MOD X GEN III Modular Rifle System and additional Leupold DeltaPoint PRO Red Dot Sight installed on it."
ITEM.category = "ZONA Weapons (7.62x51mm)"

ITEM.model = "models/cotz/zona/remington700_bas_mod_x_gen3/w_remington700_bas_mod_x_gen3.mdl"

ITEM.price = 36000
ITEM.width = 6
ITEM.height = 2
ITEM.unloadedweight = 3.7
ITEM.bulletweight = 0.02533

ITEM.class = "cw_cotz_zona_remington700_bas_mod_x_gen3"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(7.33478, -205.254, 1.29829),
	ang = Angle(0, 90, 0),
	fov = 10.860,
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
						["Model"] = "models/cotz/zona/remington700_bas_mod_x_gen3/w_remington700_bas_mod_x_gen3.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(11.973, -3.826, -2.786),
						["UniqueID"] = "5187325474",
						["Bone"] = "spine 2",
						["Name"] = "remington700_bas_mod_x_gen3",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1363789404",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_remington700_bas_mod_x_gen3@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2136702014",
	},
},
}
