ITEM.name = "MPS Auto Assault-12 Gen 2"
ITEM.description = "MPS Auto Assault-12 Gen 2, chambered for 12 Gauge."
ITEM.longdesc = "The AA-12 (Auto Assault-12) Gen 2 is a reliable full-auto 12-gauge shotgun. The second generation features a mount for installing optics. This shotgun is distinguished by its recoil pulse accumulation, which makes the recoil feel smooth without sacrificing fire rate and stopping power. The AA-12 is designed for military and police units. Manufactured by Military Police Systems."
ITEM.category = "ZONA Weapons (12 Gauge)"

ITEM.model = "models/cotz/zona/eft_aa12_tan/w_eft_aa12_tan.mdl"

ITEM.price = 25000
ITEM.width = 6
ITEM.height = 1
ITEM.unloadedweight = 6.2
ITEM.bulletweight = 0.045

ITEM.class = "cw_cotz_zona_eft_aa12_tan"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(14.26275, -228.73854, -2.87076),
	ang = Angle(0, 90, 0),
	fov = 10.764,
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
						["Model"] = "models/cotz/zona/eft_aa12_tan/w_eft_aa12_tan.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(19.065, 19.66, -6.656),
						["UniqueID"] = "1512228881",
						["Bone"] = "spine 2",
						["Name"] = "eft_aa12_tan",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "5072441455",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_eft_aa12_tan@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3765277197",
	},
},
}
