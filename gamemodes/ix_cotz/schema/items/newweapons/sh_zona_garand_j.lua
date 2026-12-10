ITEM.name = "M1 Garand"
ITEM.description = "M1 Garand, chambered for 7.62x51MM."
ITEM.longdesc = "The M1 Garand, chambered in .30-06 Springfield, is a semi-automatic rifle that became the standard service rifle for the U.S. military during World War II and the Korean War. Designed by John Garand and officially adopted in 1936, it was the first semi-automatic rifle to be widely used by infantry in a major conflict. The M1 Garand features an 8-round en bloc clip that loads into the rifle's internal magazine, providing a significant rate of fire advantage over the bolt-action rifles of its time. Its robust design, reliability in harsh conditions, and powerful .30-06 cartridge made it a favorite among soldiers, earning it the nickname \"the greatest battle implement ever devised\" by General George S. Patton."
ITEM.category = "ZONA Weapons (7.62x51mm)"

ITEM.model = "models/cotz/zona/garand_j/w_garand_j.mdl"

ITEM.price = 42000
ITEM.width = 6
ITEM.height = 2
ITEM.unloadedweight = 3.8
ITEM.bulletweight = 0.03

ITEM.class = "cw_cotz_zona_garand_j"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(21.36977, -205.13564, 2.29072),
	ang = Angle(0, 90, 0),
	fov = 13.664,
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
						["Model"] = "models/cotz/zona/garand_j/w_garand_j.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(25.813, -3.743, -0.251),
						["UniqueID"] = "2491918616",
						["Bone"] = "spine 2",
						["Name"] = "garand_j",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4034031974",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_garand_j@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4803834628",
	},
},
}
