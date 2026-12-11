ITEM.name = "M700 The Deer Hunter"
ITEM.description = "M700 The Deer Hunter, chambered for .338 Lapua."
ITEM.longdesc = "The Deer Hunter is modification of Remington Model 700 for precise shooting on very long distances."
ITEM.category = "ZONA Weapons (.338 Lapua)"

ITEM.model = "models/cotz/zona/remington700_bas_lapua700/w_remington700_bas_lapua700.mdl"

ITEM.price = 65000
ITEM.width = 6
ITEM.height = 1
ITEM.unloadedweight = 3.95
ITEM.bulletweight = 0.044

ITEM.class = "cw_cotz_zona_remington700_bas_lapua700"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(8.51982, -205.2665, 1.05086),
	ang = Angle(0, 90, 0),
	fov = 10.098,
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
						["Model"] = "models/cotz/zona/remington700_bas_lapua700/w_remington700_bas_lapua700.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(13.178, -3.803, -2.901),
						["UniqueID"] = "4660376986",
						["Bone"] = "spine 2",
						["Name"] = "remington700_bas_lapua700",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1907514852",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_remington700_bas_lapua700@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2618599302",
	},
},
}
