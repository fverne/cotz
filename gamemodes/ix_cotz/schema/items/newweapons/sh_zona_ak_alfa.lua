ITEM.name = "CAA AK-Alfa"
ITEM.description = "CAA AK-Alfa, chambered for 7.62x39MM."
ITEM.longdesc = "Developed in Israel by Command Arms & Acessories (CAA), the AK-Alfa assault rifle was first presented to the public in 2016. This weapon is marketed under two brands - \"Kalashnikov USA\" and \"Kalashnikov Israel\". Apparently, this weapon got into the Zone with the the ISG fuction. The AK-Alpha assault rifle is an attempt to improve the ergonomics of the AK rifle while maintaining its main advantages - high reliability and ease of maintenance.\nThe base for the AK-Alpha is the receiver, the barrel with the gas tube, the bolt group and the main components of the trigger of the Russian-made Saiga carbine."
ITEM.category = "ZONA Weapons (7.62x39mm)"

ITEM.model = "models/cotz/zona/ak_alfa/w_ak_alfa.mdl"

ITEM.price = 25150
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 3.5
ITEM.bulletweight = 0.016

ITEM.class = "cw_cotz_zona_ak_alfa"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(5.83983, -204.99388, -0.64762),
	ang = Angle(0, 90, 0),
	fov = 10.347,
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
						["Model"] = "models/cotz/zona/ak_alfa/w_ak_alfa.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(10.705, -4.144, -4.879),
						["UniqueID"] = "3744206230",
						["Bone"] = "spine 2",
						["Name"] = "ak_alfa",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2336556520",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_ak_alfa@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1432305546",
	},
},
}
