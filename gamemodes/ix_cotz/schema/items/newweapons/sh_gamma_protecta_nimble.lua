ITEM.name = "Armsel Protecta Custom"
ITEM.description = "Armsel Protecta Custom, chambered for 12 Gauge."
ITEM.longdesc = "The uniquely designed Armsel Protecta (also known as the Striker) is a rotating cylinder-fed 12-gauge shotgun developed for riot control and infantry combat and was intended to provide extreme firepower for militarized units. Antiquated now by the Russian Saiga-12 and the American AA-12, the Protecta was a revolutionary weapon at the time benefiting from a large magazine and a high effective rate of fire, though its bulkiness, considerable weight and long reload time are the trade-offs for these advantages. This model once belonged to a mercenary named \"Tank\" who took the time to modify the weapon for increased muzzle velocity and rate of fire."
ITEM.category = "GAMMA Weapons (12 Gauge)"

ITEM.model = "models/cotz/gamma/world/w_protecta_nimble.mdl"

ITEM.price = 25000
ITEM.width = 6
ITEM.height = 1
ITEM.unloadedweight = 4.8
ITEM.bulletweight = 0.045

ITEM.class = "cw_cotz_gamma_protecta_nimble"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(5.13501, -299.78492, 2.43293),
	ang = Angle(0, 90, 0),
	fov = 10.935,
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
						["Model"] = "models/cotz/gamma/world/w_protecta_nimble.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(9.684, -5.849, -1.858),
						["UniqueID"] = "3804791741",
						["Bone"] = "spine 2",
						["Name"] = "protecta_nimble",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2259782595",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_protecta_nimble@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1494440353",
	},
},
}
