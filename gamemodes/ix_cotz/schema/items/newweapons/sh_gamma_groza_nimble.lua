ITEM.name = "OTs-14 Groza \"Storm\""
ITEM.description = "OTs-14 Groza \"Storm\", chambered for 5.45x39mm."
ITEM.longdesc = "The Groza \"Thunder\" modular assault rifle was intended for various special forces in the Russian Army and Internal Affairs Ministry as a dedicated urban warfare weapon. It features a bullpup design with a 40mm grenade launcher located in place of the removable foregrip."
ITEM.category = "GAMMA Weapons (5.45x39mm)"

ITEM.model = "models/cotz/gamma/world/w_groza_nimble.mdl"

ITEM.price = 24000
ITEM.width = 4
ITEM.height = 2
ITEM.unloadedweight = 4.1
ITEM.bulletweight = 0.010666667

ITEM.class = "cw_cotz_gamma_groza_nimble"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(-0.85545, -331.40948, 2.23519),
	ang = Angle(0, 90, 0),
	fov = 5.833,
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
						["Model"] = "models/cotz/gamma/world/w_groza_nimble.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(3.751, -5.856, -2.717),
						["UniqueID"] = "2029129993",
						["Bone"] = "spine 2",
						["Name"] = "groza_nimble",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4513532279",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_groza_nimble@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3265084181",
	},
},
}
