ITEM.name = "HK416A5"
ITEM.description = "HK416A5, chambered for 5.56x45MM."
ITEM.longdesc = "The HK416 A5 is an improved variant of HK416 with ambidextrous controls that was first seen in the Individual Carbine competition. It features a stock similar to that of the G28 designated marksman rifle, except slimmer and non-adjustable. The rifle features an improved tool-less adjustable gas regulator for suppressor use, which can accommodate barrel lengths down to 267 mm (10.5 in) without modifications. It also features a redesigned lower receiver with ambidextrous fire controls, optimised magazine and ammunition compatibility, a repair kit housed inside the pistol grip, and a Flat Dark Earth colour scheme."
ITEM.category = "ZONA Weapons (5.56x45mm)"

ITEM.model = "models/cotz/zona/hk416a5/w_hk416a5.mdl"

ITEM.price = 24900
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 3.1
ITEM.bulletweight = 0.01133

ITEM.class = "cw_cotz_zona_hk416a5"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(13.97312, -206.38946, -4.48643),
	ang = Angle(0, 90, 0),
	fov = 10.011,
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
						["Model"] = "models/cotz/zona/hk416a5/w_hk416a5.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(19.196, -2.719, -7.827),
						["UniqueID"] = "4569799455",
						["Bone"] = "spine 2",
						["Name"] = "hk416a5",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1956148065",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_hk416a5@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2855186691",
	},
},
}
