ITEM.name = "AK 5C ISG Special"
ITEM.description = "AK 5C ISG Special, chambered for 5.56x45MM."
ITEM.longdesc = "A version of the FN FNC assault rifle made for the Swedish Armed Forces and modified to adapt to the partially subarctic Swedish climate. The AK 5C is the modernized version of the original AK 5 with improvements including a new rail system, iron sights and bolt catch. This model has been extensively modified."
ITEM.category = "ZONA Weapons (5.56x45mm)"

ITEM.model = "models/cotz/zona/ak5c_bas_5c_tik/w_ak5c_bas_5c_tik.mdl"

ITEM.price = 17000
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 4.7
ITEM.bulletweight = 0.01133

ITEM.class = "cw_cotz_zona_ak5c_bas_5c_tik"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(12.67961, -206.57583, -2.75423),
	ang = Angle(0, 90, 0),
	fov = 9.452,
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
						["Model"] = "models/cotz/zona/ak5c_bas_5c_tik/w_ak5c_bas_5c_tik.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(17.718, -2.515, -6.252),
						["UniqueID"] = "4921329438",
						["Bone"] = "spine 2",
						["Name"] = "ak5c_bas_5c_tik",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1092390752",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_ak5c_bas_5c_tik@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2408207618",
	},
},
}
