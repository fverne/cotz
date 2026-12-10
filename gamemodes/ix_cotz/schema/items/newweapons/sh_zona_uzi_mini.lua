ITEM.name = "IMI Mini Uzi"
ITEM.description = "IMI Mini Uzi, chambered for 9x19MM."
ITEM.longdesc = "A boxy open-bolt design that feeds its magazine through the pistol grip."
ITEM.category = "ZONA Weapons (9x19mm)"

ITEM.model = "models/cotz/zona/uzi_mini/w_uzi_mini.mdl"

ITEM.price = 9600
ITEM.width = 3
ITEM.height = 2
ITEM.unloadedweight = 2.7
ITEM.bulletweight = 0.012

ITEM.class = "cw_cotz_zona_uzi_mini"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(-3.08659, -205.35062, -3.31509),
	ang = Angle(0, 90, 0),
	fov = 5.913,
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
						["Angles"] = Angle(6.327, -179.251, -178.795),
						["Model"] = "models/cotz/zona/uzi_mini/w_uzi_mini.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(2.125, -3.956, -8.521),
						["UniqueID"] = "4919512162",
						["Bone"] = "spine 2",
						["Name"] = "uzi_mini",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1094665244",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_uzi_mini@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2405760638",
	},
},
}
