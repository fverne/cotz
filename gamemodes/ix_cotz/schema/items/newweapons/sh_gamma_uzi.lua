ITEM.name = "IMI Uzi"
ITEM.description = "IMI Uzi, chambered for 9x19mm."
ITEM.longdesc = "A boxy open-bolt design that feeds its magazine through the pistol grip."
ITEM.category = "GAMMA Weapons (9x19mm)"

ITEM.model = "models/cotz/gamma/world/w_uzi.mdl"

ITEM.price = 7500
ITEM.width = 3
ITEM.height = 2
ITEM.unloadedweight = 3.5
ITEM.bulletweight = 0.012

ITEM.class = "cw_cotz_gamma_uzi"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(2.24711, -263.72846, 0.84645),
	ang = Angle(0, 90, 0),
	fov = 5.435,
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
						["Model"] = "models/cotz/gamma/world/w_uzi.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(6.987, -5.784, -3.756),
						["UniqueID"] = "3563646589",
						["Bone"] = "spine 2",
						["Name"] = "uzi",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2962236931",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_uzi@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1580588129",
	},
},
}
