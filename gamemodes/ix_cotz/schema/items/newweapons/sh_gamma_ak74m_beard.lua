ITEM.name = "AK-74M \"Venom\""
ITEM.description = "AK-74M \"Venom\", chambered for 5.45x39mm."
ITEM.longdesc = "An improved version of the AK-74 and the service rifle of the Russian Federation, designed with modern and composite materials to significantly reduce weight and improve accuracy. Each AK-74M is fitted with a side-rail bracket for mounting optics. The \"Venom\" was made at Skadovsk and Yanov Station on request by Beard for a lightweight and dependable AK74M varient. It has been equipped with a laser designator, extended magazine and tweaked for better reliability within the Zone's harsh conditions."
ITEM.category = "GAMMA Weapons (5.45x39mm)"

ITEM.model = "models/cotz/gamma/world/w_ak74m_beard.mdl"

ITEM.price = 18500
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 3.0
ITEM.bulletweight = 0.010666667

ITEM.class = "cw_cotz_gamma_ak74m_beard"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(5.28837, -212.966, -0.29905),
	ang = Angle(0, 90, 0),
	fov = 10.405,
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
						["Angles"] = Angle(6.329, -179.248, -178.796),
						["Model"] = "models/cotz/gamma/world/w_ak74m_beard.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(10.132, -5.405, -4.566),
						["UniqueID"] = "4195365605",
						["Bone"] = "spine 2",
						["Name"] = "ak74m_beard",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2380847771",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_ak74m_beard@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1069230329",
	},
},
}
