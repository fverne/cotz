ITEM.name = "CMMG Mk47 Mutant"
ITEM.description = "CMMG Mk47 Mutant, chambered for 7.62x39mm."
ITEM.longdesc = "An AR-style rifle built to take curved AK magazines."
ITEM.category = "GAMMA Weapons (7.62x39mm)"

ITEM.model = "models/cotz/gamma/world/w_mk47.mdl"

ITEM.price = 21000
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 3.26
ITEM.bulletweight = 0.016

ITEM.class = "cw_cotz_gamma_mk47"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(5.73925, -279.3267, 1.83496),
	ang = Angle(0, 90, 0),
	fov = 7.994,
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
						["Model"] = "models/cotz/gamma/world/w_mk47.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(10.344, -5.282, -2.398),
						["UniqueID"] = "3460683443",
						["Bone"] = "spine 2",
						["Name"] = "mk47",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3123396301",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_mk47@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1687749807",
	},
},
}
