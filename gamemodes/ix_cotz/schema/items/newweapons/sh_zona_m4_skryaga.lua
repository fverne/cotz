ITEM.name = "Skinflint's AR"
ITEM.description = "Skinflint's AR, chambered for 5.56x45MM."
ITEM.longdesc = "Like Beard, a merchant from Zaton, in his time, Skryaga also decided to earn extra money by selling carbines in \"his\" body kit. The result was a good, light and very ergonomic barrel based on the M4."
ITEM.category = "ZONA Weapons (5.56x45mm)"

ITEM.model = "models/cotz/zona/m4_skryaga/w_m4_skryaga.mdl"

ITEM.price = 23100
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 2.4
ITEM.bulletweight = 0.01133

ITEM.class = "cw_cotz_zona_m4_skryaga"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(10.03088, -206.67318, -2.84732),
	ang = Angle(0, 90, 0),
	fov = 8.626,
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
						["Model"] = "models/cotz/zona/m4_skryaga/w_m4_skryaga.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(15.095, -2.454, -6.638),
						["UniqueID"] = "1780184102",
						["Bone"] = "spine 2",
						["Name"] = "m4_skryaga",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4267088984",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_m4_skryaga@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3497027130",
	},
},
}
