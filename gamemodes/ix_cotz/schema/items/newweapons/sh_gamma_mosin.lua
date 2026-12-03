ITEM.name = "Mosin Nagant"
ITEM.description = "Mosin Nagant, chambered for 7.62x54mmR."
ITEM.longdesc = "The M1891 is bolt-action, internal magazine-fed military rifle used by the armed forces of the Russian Empire, the Soviet Union and various other states. It is one of the most mass-produced military bolt-action rifles in history, with over 37 million units produced since 1891. In spite of its age, it has been used in various conflicts around the world up to present day. Though the Mosin is unable to accommodate the increased barrel pressure of AP rounds, that didn't stop it from being extremely successful in World War II as a sniper rifle when equipped with a 4.0x PE or 3.5x PU scope."
ITEM.category = "GAMMA Weapons (7.62x54mmR)"

ITEM.model = "models/cotz/gamma/world/mosin.mdl"

ITEM.price = 26000
ITEM.width = 6
ITEM.height = 1
ITEM.unloadedweight = 4.1
ITEM.bulletweight = 0.022

ITEM.class = "cw_cotz_gamma_mosin"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(13.14785, -249.19081, 0.7354),
	ang = Angle(0, 90, 0),
	fov = 11.935,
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
						["Model"] = "models/cotz/gamma/world/mosin.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(17.885, -4.804, -2.683),
						["UniqueID"] = "4932517425",
						["Bone"] = "spine 2",
						["Name"] = "mosin",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1106826831",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_mosin@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2345339949",
	},
},
}
