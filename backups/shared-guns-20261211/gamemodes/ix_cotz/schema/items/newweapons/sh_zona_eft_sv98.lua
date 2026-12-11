ITEM.name = "SV-98"
ITEM.description = "SV-98, chambered for 7.62x54MMR."
ITEM.longdesc = "The SV-98 is a Russian sniper rifle developed in 1998-2000 by a group of weapon engineers led by V.Stronskly and Serially produced by IzhMash group. It is a magazine-fed bolt-action rifle, designed to engage military personnel at the distances of up to 1000m."
ITEM.category = "ZONA Weapons (7.62x54mmR)"

ITEM.model = "models/cotz/zona/eft_sv98/w_eft_sv98.mdl"

ITEM.price = 7350
ITEM.width = 6
ITEM.height = 1
ITEM.unloadedweight = 6.2
ITEM.bulletweight = 0.022

ITEM.class = "cw_cotz_zona_eft_sv98"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(12.64456, -205.66905, 0.95052),
	ang = Angle(0, 90, 0),
	fov = 12.984,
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
						["Model"] = "models/cotz/zona/eft_sv98/w_eft_sv98.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(17.284, -3.349, -2.555),
						["UniqueID"] = "3742610202",
						["Bone"] = "spine 2",
						["Name"] = "eft_sv98",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2329828196",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_eft_sv98@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1422436614",
	},
},
}
