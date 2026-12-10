ITEM.name = "Beretta Cx4 Storm"
ITEM.description = "Beretta Cx4 Storm, chambered for .45 ACP."
ITEM.longdesc = "The Beretta Cx4 Storm is a pistol-calibre semi-automatic carbine aimed at the sporting, personal defense and law enforcement markets. It was designed to accept magazines from different Beretta pistol platforms (92/96, 8000 \"Cougar\" series, Px4) using adapters. The CX4 is available in 9x19mm Parabellum, .45 ACP. The .45 model can only use 8000 \"Cougar\" magazines."
ITEM.category = "ZONA Weapons (.45 ACP)"

ITEM.model = "models/cotz/zona/storm/w_storm.mdl"

ITEM.price = 16200
ITEM.width = 3
ITEM.height = 2
ITEM.unloadedweight = 2.7
ITEM.bulletweight = 0.02071

ITEM.class = "cw_cotz_zona_storm"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(-0.59644, -204.96276, -1.1898),
	ang = Angle(0, 90, 0),
	fov = 9.441,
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
						["Model"] = "models/cotz/zona/storm/w_storm.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(4.369, -4.269, -6.126),
						["UniqueID"] = "5092923547",
						["Bone"] = "spine 2",
						["Name"] = "storm",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1533624549",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_storm@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2235236999",
	},
},
}
