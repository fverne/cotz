ITEM.name = "MP-443 Grach"
ITEM.description = "MP-443 Grach, chambered for 9x19mm."
ITEM.longdesc = "The Grach foregoes a round hammer spur in favor of a flat, square profile at the back of the slide."
ITEM.category = "GAMMA Weapons (9x19mm)"

ITEM.model = "models/cotz/gamma/world/w_mp443.mdl"

ITEM.price = 3400
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 0.95
ITEM.bulletweight = 0.012

ITEM.class = "cw_cotz_gamma_mp443"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(2.45975, -253.64068, 0.83478),
	ang = Angle(0, 90, 0),
	fov = 2.311,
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
						["Angles"] = Angle(-21.645, -95.326, -30.628),
						["Model"] = "models/cotz/gamma/world/w_mp443.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-8.255, 5.956, 2.075),
						["UniqueID"] = "1168996602",
						["Bone"] = "pelvis",
						["Name"] = "mp443",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4861501572",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_mp443@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3957482214",
	},
},
}
