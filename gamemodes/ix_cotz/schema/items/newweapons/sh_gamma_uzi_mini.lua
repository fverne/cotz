ITEM.name = "IMI Mini Uzi"
ITEM.description = "IMI Mini Uzi, chambered for 9x19mm."
ITEM.longdesc = "A boxy open-bolt design that feeds its magazine through the pistol grip."
ITEM.category = "GAMMA Weapons (Extra Ports)"

ITEM.model = "models/cotz/gamma/world/uzi_mini.mdl"

ITEM.price = 7500
ITEM.width = 3
ITEM.height = 2
ITEM.unloadedweight = 3.5
ITEM.bulletweight = 0.008

ITEM.class = "cw_cotz_gamma_uzi_mini"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(2.15798, -166.86782, 0.62841),
	ang = Angle(0, 90, 0),
	fov = 7.226,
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
						["Model"] = "models/cotz/gamma/world/uzi_mini.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(6.934, -5.013, -3.602),
						["UniqueID"] = "3310729873",
						["Bone"] = "spine 2",
						["Name"] = "uzi_mini",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2702988015",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_uzi_mini@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1871351949",
	},
},
}
