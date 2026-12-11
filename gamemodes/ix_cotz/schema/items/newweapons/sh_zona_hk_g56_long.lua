ITEM.name = "G56L"
ITEM.description = "G56L, chambered for 5.56x45MM."
ITEM.longdesc = "The HK-G56L is an extended variant of the renowned HK-G56, designed for enhanced long-range performance. This rifle features a longer barrel, optimized for improved accuracy and range, while also reducing the rate of fire to enhance controllability during sustained engagements. Chambered in 5.56x45mm NATO and utilizing the proven KRISS Vector recoil system, the HK-G56L delivers superior recoil mitigation and shooter comfort, allowing for precise and consistent shooting at extended distances. The rifle's ambidextrous controls, modular design for customization, and compatibility with standard AR-15 magazines ensure adaptability to various tactical environments. With its durable construction, high-visibility sights, and ergonomic stock, the HK-G56L is a versatile and reliable choice for shooters requiring exceptional long-range performance in a compact and maneuverable package."
ITEM.category = "ZONA Weapons (5.56x45mm)"

ITEM.model = "models/cotz/zona/hk_g56_long/w_hk_g56_long.mdl"

ITEM.price = 29000
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 2.6
ITEM.bulletweight = 0.01133

ITEM.class = "cw_cotz_zona_hk_g56_long"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(7.53446, -207.0668, -5.00791),
	ang = Angle(0, 90, 0),
	fov = 10.061,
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
						["Model"] = "models/cotz/zona/hk_g56_long/w_hk_g56_long.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(12.849, -2.135, -9.068),
						["UniqueID"] = "5172639156",
						["Bone"] = "spine 2",
						["Name"] = "hk_g56_long",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1344855498",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_hk_g56_long@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2122000296",
	},
},
}
