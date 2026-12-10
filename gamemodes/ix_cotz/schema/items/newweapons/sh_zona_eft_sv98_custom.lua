ITEM.name = "SV-98 OV"
ITEM.description = "SV-98 OV, chambered for 7.62x54MMR."
ITEM.longdesc = "The SV-98 is a Russian sniper rifle developed in 1998-2000 by a group of weapon engineers led by V.Stronskly and Serially produced by IzhMash group. It is a magazine-fed bolt-action rifle, designed to engage military personnel at the distances of up to 1000m. This customized setup, primarily named SV-98 OV, uses CNC Guns OV materials for the handguard, mounts, stock, rails, chassis, and an AGR pistol grip."
ITEM.category = "ZONA Weapons (7.62x54mmR)"

ITEM.model = "models/cotz/zona/eft_sv98_custom/w_eft_sv98_custom.mdl"

ITEM.price = 7350
ITEM.width = 3
ITEM.height = 1
ITEM.unloadedweight = 6.2
ITEM.bulletweight = 0.022

ITEM.class = "cw_cotz_zona_eft_sv98_custom"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(11.01046, -205.77353, 0.44538),
	ang = Angle(0, 90, 0),
	fov = 14.027,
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
						["Model"] = "models/cotz/zona/eft_sv98_custom/w_eft_sv98_custom.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(15.715, -3.276, -3.239),
						["UniqueID"] = "1453225670",
						["Bone"] = "spine 2",
						["Name"] = "eft_sv98_custom",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "5147696824",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_eft_sv98_custom@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3706807514",
	},
},
}
