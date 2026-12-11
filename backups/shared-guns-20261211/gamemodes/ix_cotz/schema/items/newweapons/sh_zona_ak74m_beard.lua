ITEM.name = "AK-74M Beard"
ITEM.description = "AK-74M Beard, chambered for 5.45x39MM."
ITEM.longdesc = "An improved version of the AK-74 and the service rifle of the Russian Federation, designed with modern and composite materials to significantly reduce weight and improve accuracy. Each AK-74M is fitted with a side-rail bracket for mounting optics. The \"Venom\" was made at Skadovsk and Yanov Station on request by Beard for a lightweight and dependable AK74M varient. It has been equipped with a laser designator, extended magazine and tweaked for better reliability within the Zone's harsh conditions."
ITEM.category = "ZONA Weapons (5.45x39mm)"

ITEM.model = "models/cotz/zona/ak74m_beard/w_ak74m_beard.mdl"

ITEM.price = 18500
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 3
ITEM.bulletweight = 0.01067

ITEM.class = "cw_cotz_zona_ak74m_beard"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(8.06683, -205.34454, -1.95616),
	ang = Angle(0, 90, 0),
	fov = 10.871,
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
						["Model"] = "models/cotz/zona/ak74m_beard/w_ak74m_beard.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(13.059, -3.79, -5.941),
						["UniqueID"] = "2685713524",
						["Bone"] = "spine 2",
						["Name"] = "ak74m_beard",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3286062090",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_ak74m_beard@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4727475816",
	},
},
}
