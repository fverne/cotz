ITEM.name = "CMMG Mk47 Mutant (Suppressed)"
ITEM.description = "CMMG Mk47 Mutant (Suppressed), chambered for 7.62x39mm."
ITEM.longdesc = "An AR-style rifle built to take curved AK magazines."
ITEM.category = "GAMMA Weapons (7.62x39mm)"

ITEM.model = "models/cotz/gamma/world/w_mk47_sup.mdl"

ITEM.price = 21000
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 3.26
ITEM.bulletweight = 0.016

ITEM.class = "cw_cotz_gamma_mk47_sup"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(5.76754, -269.48258, 1.62531),
	ang = Angle(0, 90, 0),
	fov = 8.285,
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
						["Model"] = "models/cotz/gamma/world/w_mk47_sup.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(10.395, -5.257, -2.604),
						["UniqueID"] = "3071785345",
						["Bone"] = "spine 2",
						["Name"] = "mk47_sup",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3538051583",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_mk47_sup@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4240745373",
	},
},
}
