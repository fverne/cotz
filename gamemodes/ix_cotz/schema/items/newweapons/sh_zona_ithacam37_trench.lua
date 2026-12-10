ITEM.name = "Ithaca M37 \"Trenchgun\""
ITEM.description = "Ithaca M37 \"Trenchgun\", chambered for 12 Gauge."
ITEM.longdesc = "The trench version of the Ithaca pump, which ejects its empty hulls downward through the receiver floor."
ITEM.category = "ZONA Weapons (12 Gauge)"

ITEM.model = "models/cotz/zona/ithacam37_trench/w_ithacam37_trench.mdl"

ITEM.price = 13500
ITEM.width = 6
ITEM.height = 1
ITEM.unloadedweight = 3.22
ITEM.bulletweight = 0.045

ITEM.class = "cw_cotz_zona_ithacam37_trench"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(3.87564, -204.71234, -1.16411),
	ang = Angle(0, 90, 0),
	fov = 13.670,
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
						["Model"] = "models/cotz/zona/ithacam37_trench/w_ithacam37_trench.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(8.813, -4.461, -5.603),
						["UniqueID"] = "4949136255",
						["Bone"] = "spine 2",
						["Name"] = "ithacam37_trench",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1123236609",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_ithacam37_trench@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2362509667",
	},
},
}
