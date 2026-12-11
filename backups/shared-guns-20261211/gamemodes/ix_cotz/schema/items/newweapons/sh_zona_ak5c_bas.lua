ITEM.name = "AK 5C"
ITEM.description = "AK 5C, chambered for 5.56x45MM."
ITEM.longdesc = "A version of the FN FNC assault rifle made for the Swedish Armed Forces and modified to adapt to the partially subarctic Swedish climate. The AK 5C is the modernized version of the original AK 5 with improvements including a new rail system, iron sights and bolt catch."
ITEM.category = "ZONA Weapons (5.56x45mm)"

ITEM.model = "models/cotz/zona/ak5c_bas/w_ak5c_bas.mdl"

ITEM.price = 17000
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 4
ITEM.bulletweight = 0.01133

ITEM.class = "cw_cotz_zona_ak5c_bas"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(11.74339, -206.65749, -2.73612),
	ang = Angle(0, 90, 0),
	fov = 10.270,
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
						["Model"] = "models/cotz/zona/ak5c_bas/w_ak5c_bas.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(16.785, -2.445, -6.338),
						["UniqueID"] = "1281812456",
						["Bone"] = "spine 2",
						["Name"] = "ak5c_bas",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "5244071830",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_ak5c_bas@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3862164980",
	},
},
}
