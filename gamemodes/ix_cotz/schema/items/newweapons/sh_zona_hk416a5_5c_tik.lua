ITEM.name = "HK416A5 ISG Special"
ITEM.description = "HK416A5 ISG Special, chambered for 5.56x45MM."
ITEM.longdesc = "The HK416 A5 is an improved variant of HK416 with ambidextrous controls that was first seen in the Individual Carbine competition. It features a stock similar to that of the G28 designated marksman rifle, except slimmer and non-adjustable. The rifle features an improved tool-less adjustable gas regulator for suppressor use, which can accommodate barrel lengths down to 267 mm (10.5 in) without modifications. It also features a redesigned lower receiver with ambidextrous fire controls, optimised magazine and ammunition compatibility, a repair kit housed inside the pistol grip, and a Flat Dark Earth colour scheme. This one is upgraded using the Special ISG AK5C Tactical Kit"
ITEM.category = "ZONA Weapons (5.56x45mm)"

ITEM.model = "models/cotz/zona/hk416a5_5c_tik/w_hk416a5_5c_tik.mdl"

ITEM.price = 24900
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 4.7
ITEM.bulletweight = 0.01133

ITEM.class = "cw_cotz_zona_hk416a5_5c_tik"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(14.31472, -206.65845, -3.98635),
	ang = Angle(0, 90, 0),
	fov = 10.726,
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
						["Model"] = "models/cotz/zona/hk416a5_5c_tik/w_hk416a5_5c_tik.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(19.478, -2.435, -7.298),
						["UniqueID"] = "3648049270",
						["Bone"] = "spine 2",
						["Name"] = "hk416a5_5c_tik",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2911389704",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_hk416a5_5c_tik@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1662909034",
	},
},
}
