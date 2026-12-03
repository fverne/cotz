ITEM.name = "Desert Eagle “Steppe Eagle”"
ITEM.description = "Desert Eagle “Steppe Eagle”, chambered for .357 Magnum."
ITEM.longdesc = "This weapon was brought to the Zone by a stalker named Logan Williams. Disguised as a TIME photographer he managed to single-handedly enter the centre of Pripyat. His current whereabouts are unknown, but he is rumoured to work as an information broker specializing in all matters related to the Zone."
ITEM.category = "GAMMA Weapons (.357 Magnum)"

ITEM.model = "models/cotz/gamma/world/desert_eagle_nimble.mdl"

ITEM.price = 15000
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 1.995
ITEM.bulletweight = 0.016153846

ITEM.class = "cw_cotz_gamma_desert_eagle_nimble"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(2.98709, -214.43757, 0.56692),
	ang = Angle(0, 90, 0),
	fov = 3.662,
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
						["Angles"] = Angle(-16.447, -95.444, -31.473),
						["Model"] = "models/cotz/gamma/world/desert_eagle_nimble.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-8.145, 6.404, 1.904),
						["UniqueID"] = "1390033945",
						["Bone"] = "pelvis",
						["Name"] = "desert_eagle_nimble",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "5211346023",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_desert_eagle_nimble@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3909422597",
	},
},
}
