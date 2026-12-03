ITEM.name = "AMB-17"
ITEM.description = "AMB-17, chambered for 9x39mm."
ITEM.longdesc = "A compact carbine built around the heavy subsonic 9x39mm cartridge."
ITEM.category = "GAMMA Weapons (9x39mm)"

ITEM.model = "models/cotz/gamma/world/w_amb17.mdl"

ITEM.price = 39500
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 3.0
ITEM.bulletweight = 0.026428571

ITEM.class = "cw_cotz_gamma_amb17"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(5.92528, -204.28549, 0.61927),
	ang = Angle(0, 90, 0),
	fov = 8.811,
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
						["Model"] = "models/cotz/gamma/world/w_amb17.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(10.658, -4.826, -3.595),
						["UniqueID"] = "2874797806",
						["Bone"] = "spine 2",
						["Name"] = "amb17",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3206489744",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_amb17@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4588887282",
	},
},
}
