ITEM.name = "PKM \"Zenit\""
ITEM.description = "PKM \"Zenit\", chambered for 7.62x54mmR."
ITEM.longdesc = "A modernized and improved version of the PK, the PKM's upgrades were primarily aimed at reducing weight, facilitating easier operation and simplifying production. A very reliable machine gun that remains in use as a front-line infantry and vehicle-mounted weapon with Russia's armed forces. This model has been manually altered to include an enlarged ammo box. This model has been extensively modified."
ITEM.category = "GAMMA Weapons (7.62x54mmR)"

ITEM.model = "models/cotz/gamma/world/w_pkm_zenit_siber.mdl"

ITEM.price = 50000
ITEM.width = 6
ITEM.height = 2
ITEM.unloadedweight = 8.400
ITEM.bulletweight = 0.018

ITEM.class = "cw_cotz_gamma_pkm_zenit_siber"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(11.26574, -235.7541, 1.18145),
	ang = Angle(0, 90, 0),
	fov = 12.549,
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
						["Angles"] = Angle(6.329, -179.248, -178.796),
						["Model"] = "models/cotz/gamma/world/w_pkm_zenit_siber.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(15.903, -4.76, -2.448),
						["UniqueID"] = "4669689987",
						["Bone"] = "spine 2",
						["Name"] = "pkm_zenit_siber",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1914390781",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_pkm_zenit_siber@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2626222751",
	},
},
}
