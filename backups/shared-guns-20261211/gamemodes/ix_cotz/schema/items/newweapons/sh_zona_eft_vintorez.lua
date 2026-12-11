ITEM.name = "VSS Vintorez"
ITEM.description = "VSS Vintorez, chambered for 9x39MM."
ITEM.longdesc = "VSS (Vintovka Sniperskaya Specialnaya - \"Special Sniper Rifle\") is an integrally suppressed sniper rifle, designed in the 80s in the TsNIITochMash institute for the needs of special-purpose teams and task forces."
ITEM.category = "ZONA Weapons (9x39mm)"

ITEM.model = "models/cotz/zona/eft_vintorez/w_eft_vintorez.mdl"

ITEM.price = 45000
ITEM.width = 5
ITEM.height = 1
ITEM.unloadedweight = 2.59
ITEM.bulletweight = 0.02467

ITEM.class = "cw_cotz_zona_eft_vintorez"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(6.55247, -208.19176, -4.81832),
	ang = Angle(0, 90, 0),
	fov = 8.383,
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
						["Model"] = "models/cotz/zona/eft_vintorez/w_eft_vintorez.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(11.84, -1.019, -9.012),
						["UniqueID"] = "2004265620",
						["Bone"] = "spine 2",
						["Name"] = "eft_vintorez",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4621820650",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_eft_vintorez@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3173621896",
	},
},
}
