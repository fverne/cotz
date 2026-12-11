ITEM.name = "PKM Zenit"
ITEM.description = "PKM Zenit, chambered for 7.62x54MMR."
ITEM.longdesc = "A modernized and improved version of the PK, the PKM's upgrades were primarily aimed at reducing weight, facilitating easier operation and simplifying production. A very reliable machine gun that remains in use as a front-line infantry and vehicle-mounted weapon with Russia's armed forces. This model has been manually altered to include an enlarged ammo box. This model has been extensively modified."
ITEM.category = "ZONA Weapons (7.62x54mmR)"

ITEM.model = "models/cotz/zona/pkm_zenit_siber/w_pkm_zenit_siber.mdl"

ITEM.price = 50000
ITEM.width = 6
ITEM.height = 2
ITEM.unloadedweight = 8.4
ITEM.bulletweight = 0.036

ITEM.class = "cw_cotz_zona_pkm_zenit_siber"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(8.80164, -205.66569, 0.03171),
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
						["Angles"] = Angle(6.327, -179.251, -178.795),
						["Model"] = "models/cotz/zona/pkm_zenit_siber/w_pkm_zenit_siber.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(13.566, -3.42, -3.891),
						["UniqueID"] = "4849374114",
						["Bone"] = "spine 2",
						["Name"] = "pkm_zenit_siber",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1155955676",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_pkm_zenit_siber@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2596325822",
	},
},
}
