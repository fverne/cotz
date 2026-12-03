ITEM.name = "AK-74M"
ITEM.description = "AK-74M, chambered for 5.45x39mm."
ITEM.longdesc = "An improved version of the AK-74 and the service rifle of the Russian Federation, designed with modern and composite materials to significantly reduce weight and improve accuracy. Each AK-74M is fitted with a side-rail bracket for mounting optics."
ITEM.category = "GAMMA Weapons (5.45x39mm)"

ITEM.model = "models/cotz/gamma/world/w_ak74m_n.mdl"

ITEM.price = 18500
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 3.4
ITEM.bulletweight = 0.010666667

ITEM.class = "cw_cotz_gamma_ak74m_n"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(6.97114, -204.53014, 0.63521),
	ang = Angle(0, 90, 0),
	fov = 11.065,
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
						["Model"] = "models/cotz/gamma/world/w_ak74m_n.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(11.693, -4.567, -3.469),
						["UniqueID"] = "5168512388",
						["Bone"] = "spine 2",
						["Name"] = "ak74m_n",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1340593658",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_ak74m_n@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2109607832",
	},
},
}
