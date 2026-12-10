ITEM.name = "AKMSN"
ITEM.description = "AKMSN, chambered for 7.62x39MM."
ITEM.longdesc = "An improved version of the AK-47 rifle featuring detailed improvements and enhancements that optimized the rifle for mass production. Among these changes, the AKM's weight was reduced, the accuracy during automatic fire was increased and several reliability issues were addressed.  All AKMS rifles came equipped with an under-folding metal shoulder stock in place of the fixed wooden stock."
ITEM.category = "ZONA Weapons (7.62x39mm)"

ITEM.model = "models/cotz/zona/akms/w_akms.mdl"

ITEM.price = 19250
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 3.3
ITEM.bulletweight = 0.016

ITEM.class = "cw_cotz_zona_akms"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(-9.10482, -205.67026, -4.45041),
	ang = Angle(0, 90, 0),
	fov = 10.491,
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
						["Model"] = "models/cotz/zona/akms/w_akms.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-3.734, -3.737, -10.319),
						["UniqueID"] = "2365081381",
						["Bone"] = "spine 2",
						["Name"] = "akms",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4177579867",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_akms@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4943189305",
	},
},
}
