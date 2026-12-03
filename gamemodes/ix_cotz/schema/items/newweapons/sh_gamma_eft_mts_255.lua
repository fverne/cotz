ITEM.name = "MTS-255"
ITEM.description = "MTS-255, chambered for .410 buckshot."
ITEM.longdesc = "Shells sit in a five-round revolving cylinder behind the barrel, rotated by a hammer the shooter cocks."
ITEM.category = "GAMMA Weapons (.410 Bore)"

ITEM.model = "models/cotz/gamma/world/w_eft_mts_255.mdl"

ITEM.price = 8000
ITEM.width = 4
ITEM.height = 1
ITEM.unloadedweight = 3.4
ITEM.bulletweight = 0.015

ITEM.previousAmmo = "20x70MM"
ITEM.class = "cw_cotz_gamma_eft_mts_255"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(7.26274, -203.30013, 0.06895),
	ang = Angle(0, 90, 0),
	fov = 9.866,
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
						["Model"] = "models/cotz/gamma/world/w_eft_mts_255.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(12.052, -5.214, -3.986),
						["UniqueID"] = "2216056059",
						["Bone"] = "spine 2",
						["Name"] = "eft_mts_255",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3755719813",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_eft_mts_255@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "5063149287",
	},
},
}
