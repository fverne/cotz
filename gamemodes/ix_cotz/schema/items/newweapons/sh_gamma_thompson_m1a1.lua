ITEM.name = "Thompson M1A1"
ITEM.description = "Thompson M1A1, chambered for .45 ACP."
ITEM.longdesc = "A heavy steel Thompson with a wooden stock and a straight sighting line."
ITEM.category = "GAMMA Weapons (.45 ACP)"

ITEM.model = "models/cotz/gamma/world/w_thompson_m1a1.mdl"

ITEM.price = 18000
ITEM.width = 4
ITEM.height = 2
ITEM.unloadedweight = 4.7
ITEM.bulletweight = 0.020714286

ITEM.class = "cw_cotz_gamma_thompson_m1a1"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(1.72642, -248.21076, 0.10953),
	ang = Angle(0, 90, 0),
	fov = 8.989,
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
						["Model"] = "models/cotz/gamma/world/w_thompson_m1a1.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(6.546, -5.304, -4.556),
						["UniqueID"] = "2172773626",
						["Bone"] = "spine 2",
						["Name"] = "thompson_m1a1",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3849792644",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_thompson_m1a1@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "5289866982",
	},
},
}
