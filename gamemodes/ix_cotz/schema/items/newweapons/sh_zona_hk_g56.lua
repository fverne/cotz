ITEM.name = "G56"
ITEM.description = "G56, chambered for 5.56x45MM."
ITEM.longdesc = "The HK-G56 is a groundbreaking collaboration between Heckler & Koch (HK) and KRISS USA, combining HK's precision engineering with KRISS's innovative firearm technology. Chambered in 5.56x45mm NATO and utilizing the KRISS Vector recoil system, this assault rifle offers unmatched recoil mitigation and shooter control. Featuring ambidextrous controls, a modular design for customization, and high-visibility sights, the HK-G56 excels in accuracy, reliability, and ergonomic comfort. Its durable construction and compatibility with standard AR-15 magazines make it a versatile and reliable choice for military, law enforcement, and civilian shooters alike."
ITEM.category = "ZONA Weapons (5.56x45mm)"

ITEM.model = "models/cotz/zona/hk_g56/w_hk_g56.mdl"

ITEM.price = 29000
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 2.6
ITEM.bulletweight = 0.01133

ITEM.class = "cw_cotz_zona_hk_g56"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(9.56532, -207.46357, -4.5827),
	ang = Angle(0, 90, 0),
	fov = 8.822,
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
						["Model"] = "models/cotz/zona/hk_g56/w_hk_g56.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(14.816, -1.704, -8.43),
						["UniqueID"] = "2960582867",
						["Bone"] = "spine 2",
						["Name"] = "hk_g56",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3565301933",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_hk_g56@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4465095375",
	},
},
}
