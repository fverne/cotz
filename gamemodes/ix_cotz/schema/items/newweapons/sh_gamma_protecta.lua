ITEM.name = "Armsel Protecta"
ITEM.description = "Armsel Protecta, chambered for 12 Gauge."
ITEM.longdesc = "The uniquely designed Armsel Protecta (also known as the Striker) is a rotating cylinder-fed 12-gauge shotgun developed for riot control and infantry combat and was intended to provide extreme firepower for militarized units. Antiquated now by the Russian Saiga-12 and the American AA-12, the Protecta was a revolutionary weapon at the time benefiting from a large magazine and a high effective rate of fire, though its bulkiness, considerable weight and long reload time are the trade-offs for these advantages."
ITEM.category = "GAMMA Weapons (12 Gauge)"

ITEM.model = "models/cotz/gamma/world/w_protecta.mdl"

ITEM.price = 28900
ITEM.width = 3
ITEM.height = 1
ITEM.unloadedweight = 4.2
ITEM.bulletweight = 0.045

ITEM.class = "cw_cotz_gamma_protecta"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(5.06231, -262.1963, 2.37093),
	ang = Angle(0, 90, 0),
	fov = 9.789,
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
						["Model"] = "models/cotz/gamma/world/w_protecta.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(9.616, -5.61, -1.933),
						["UniqueID"] = "2173833996",
						["Bone"] = "spine 2",
						["Name"] = "protecta",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3848731506",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_protecta@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "5288839440",
	},
},
}
