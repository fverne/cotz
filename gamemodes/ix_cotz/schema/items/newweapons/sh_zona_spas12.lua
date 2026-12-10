ITEM.name = "SPAS-12"
ITEM.description = "SPAS-12, chambered for 12 Gauge."
ITEM.longdesc = "The SPAS-12 can be switched between pump and gas operation with a button on its forend."
ITEM.category = "ZONA Weapons (12 Gauge)"

ITEM.model = "models/cotz/zona/spas12/w_spas12.mdl"

ITEM.price = 14000
ITEM.width = 5
ITEM.height = 1
ITEM.unloadedweight = 4.13
ITEM.bulletweight = 0.045

ITEM.class = "cw_cotz_zona_spas12"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(2.66068, -205.19742, -1.11007),
	ang = Angle(0, 90, 0),
	fov = 9.166,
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
						["Model"] = "models/cotz/zona/spas12/w_spas12.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(7.595, -3.991, -5.693),
						["UniqueID"] = "2938988977",
						["Bone"] = "spine 2",
						["Name"] = "spas12",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3678712271",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_spas12@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4385305517",
	},
},
}
