ITEM.name = "OC-14 Groza"
ITEM.description = "OC-14 Groza, chambered for 9x39mm."
ITEM.longdesc = "The Groza \"Thunder\" modular assault rifle was intended for various special forces in the Russian Army and Internal Affairs Ministry as a dedicated urban warfare weapon. It features a bullpup design with a 40mm grenade launcher located in place of the removable foregrip."
ITEM.category = "GAMMA Weapons (9x39mm)"

ITEM.model = "models/cotz/gamma/world/w_groza.mdl"

ITEM.price = 38000
ITEM.width = 4
ITEM.height = 2
ITEM.unloadedweight = 4.0
ITEM.bulletweight = 0.026428571

ITEM.class = "cw_cotz_gamma_groza"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(-1.38896, -263.38171, 1.59804),
	ang = Angle(0, 90, 0),
	fov = 7.334,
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
						["Model"] = "models/cotz/gamma/world/w_groza.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(3.288, -5.595, -3.414),
						["UniqueID"] = "3484261289",
						["Bone"] = "spine 2",
						["Name"] = "groza",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3015996375",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_groza@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1776464309",
	},
},
}
