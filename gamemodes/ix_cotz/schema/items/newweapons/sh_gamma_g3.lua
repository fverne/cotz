ITEM.name = "G3A3"
ITEM.description = "G3A3, chambered for 7.62x51mm."
ITEM.longdesc = "In the world of battle rifles, the Heckler and Koch G3 is an important part of firearms history, known for being incredibly durable, reliable and decently accurate. The A3 varient features a retractable stock."
ITEM.category = "GAMMA Weapons (7.62x51mm)"

ITEM.model = "models/cotz/gamma/world/w_g3.mdl"

ITEM.price = 34250
ITEM.width = 6
ITEM.height = 2
ITEM.unloadedweight = 4.63
ITEM.bulletweight = 0.025333333

ITEM.class = "cw_cotz_gamma_g3"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(7.35541, -189.15543, 2.00416),
	ang = Angle(0, 90, 0),
	fov = 13.034,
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
						["Model"] = "models/cotz/gamma/world/w_g3.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(11.928, -4.926, -2.058),
						["UniqueID"] = "4251305251",
						["Bone"] = "spine 2",
						["Name"] = "g3",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1770802525",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_g3@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3074070335",
	},
},
}
