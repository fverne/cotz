ITEM.name = "Molot Arms VPO-215 Gornostay"
ITEM.description = "Molot Arms VPO-215 Gornostay, chambered for 7.62x39MM."
ITEM.longdesc = "VPO-215 \"Gornostay\" (\"Ermine\") is a Russian-made bolt-action rifle designed for hunting and sport shooting, manufactured by Molot Arms. Chambered in 7.62x39 ammo."
ITEM.category = "ZONA Weapons (7.62x39mm)"

ITEM.model = "models/cotz/zona/eft_vpo_215/w_eft_vpo_215.mdl"

ITEM.price = 7350
ITEM.width = 3
ITEM.height = 1
ITEM.unloadedweight = 3.89
ITEM.bulletweight = 0.016

ITEM.class = "cw_cotz_zona_eft_vpo_215"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(4.54535, -205.48958, -0.46989),
	ang = Angle(0, 90, 0),
	fov = 12.334,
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
						["Model"] = "models/cotz/zona/eft_vpo_215/w_eft_vpo_215.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(9.394, -3.662, -4.855),
						["UniqueID"] = "4793316506",
						["Bone"] = "spine 2",
						["Name"] = "eft_vpo_215",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1237114084",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_eft_vpo_215@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2481399430",
	},
},
}
