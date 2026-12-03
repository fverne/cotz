ITEM.name = "AK-74M (Camo)"
ITEM.description = "AK-74M (Camo), chambered for 5.45x39mm."
ITEM.longdesc = "An improved version of the AK-74 and the service rifle of the Russian Federation, designed with modern and composite materials to significantly reduce weight and improve accuracy. Each AK-74M is fitted with a side-rail bracket for mounting optics."
ITEM.category = "GAMMA Weapons (5.45x39mm)"

ITEM.model = "models/cotz/gamma/world/ak74m_camo.mdl"

ITEM.price = 18500
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 3.4
ITEM.bulletweight = 0.010666667

ITEM.class = "cw_cotz_gamma_ak74m_camo"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(7.07403, -231.2102, 0.43631),
	ang = Angle(0, 90, 0),
	fov = 9.960,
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
						["Angles"] = Angle(4.247, -179.51, -179.139),
						["Model"] = "models/cotz/gamma/world/ak74m_camo.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(11.852, -5.1, -3.427),
						["UniqueID"] = "1330106946",
						["Bone"] = "spine 2",
						["Name"] = "ak74m_camo",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "5288049212",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_ak74m_camo@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3851618398",
	},
},
}
