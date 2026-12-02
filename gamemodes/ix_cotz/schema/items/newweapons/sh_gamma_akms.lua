ITEM.name = "AKMS"
ITEM.description = "AKMS, chambered for 7.62x39mm."
ITEM.longdesc = "An improved version of the AK-47 rifle featuring detailed improvements and enhancements that optimized the rifle for mass production. Among these changes, the AKM's weight was reduced, the accuracy during automatic fire was increased and several reliability issues were addressed.  All AKMS rifles came equipped with an under-folding metal shoulder stock in place of the fixed wooden stock."
ITEM.category = "GAMMA Weapons (Extra Ports)"

ITEM.model = "models/cotz/gamma/world/akms.mdl"

ITEM.price = 20500
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 3.3
ITEM.bulletweight = 0.019

ITEM.class = "cw_cotz_gamma_akms"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(6.14618, -233.86005, 0.55585),
	ang = Angle(0, 90, 0),
	fov = 9.462,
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
						["Angles"] = Angle(4.247, -179.51, -179.139),
						["Model"] = "models/cotz/gamma/world/akms.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(10.919, -5.23, -3.375),
						["UniqueID"] = "2924814266",
						["Bone"] = "spine 2",
						["Name"] = "akms",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3659265988",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_akms@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4371131814",
	},
},
}
