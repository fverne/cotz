ITEM.name = "AKMS (BAS)"
ITEM.description = "AKMS (BAS), chambered for 7.62x39mm."
ITEM.longdesc = "An improved version of the AK-47 rifle featuring detailed improvements and enhancements that optimized the rifle for mass production. Among these changes, the AKM's weight was reduced, the accuracy during automatic fire was increased and several reliability issues were addressed.  All AKMS rifles came equipped with an under-folding metal shoulder stock in place of the fixed wooden stock."
ITEM.category = "GAMMA Weapons (7.62x39mm)"

ITEM.model = "models/cotz/gamma/world/w_akms_bas.mdl"

ITEM.price = 20500
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 3.3
ITEM.bulletweight = 0.016

ITEM.class = "cw_cotz_gamma_akms_bas"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(4.95145, -204.2405, 0.49302),
	ang = Angle(0, 90, 0),
	fov = 9.865,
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
						["Model"] = "models/cotz/gamma/world/w_akms_bas.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(9.705, -4.886, -3.827),
						["UniqueID"] = "4832022818",
						["Bone"] = "spine 2",
						["Name"] = "akms_bas",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1139689820",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_akms_bas@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2581068606",
	},
},
}
