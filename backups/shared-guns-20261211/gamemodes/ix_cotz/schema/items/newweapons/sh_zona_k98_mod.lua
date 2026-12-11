ITEM.name = "Mauser 98k Forester"
ITEM.description = "Mauser 98k Forester, chambered for 7.92x33MM."
ITEM.longdesc = "A directly-modified version of the WWII German sniper rifle Mauser Karabiner 98k. The wooden stock was replaced with a more ergonomic polymer one. The rifle is equipped with an excellent sniper scope manufactured by MARCH, Japan."
ITEM.category = "ZONA Weapons (7.92x33mm)"

ITEM.model = "models/cotz/zona/k98_mod/w_k98_mod.mdl"

ITEM.price = 19000
ITEM.width = 6
ITEM.height = 1
ITEM.unloadedweight = 4.1
ITEM.bulletweight = 0.02467

ITEM.class = "cw_cotz_zona_k98_mod"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(11.97487, -205.25031, -0.18399),
	ang = Angle(0, 90, 0),
	fov = 12.893,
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
						["Model"] = "models/cotz/zona/k98_mod/w_k98_mod.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(16.748, -3.799, -3.747),
						["UniqueID"] = "1475525340",
						["Bone"] = "spine 2",
						["Name"] = "k98_mod",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "5033644706",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_k98_mod@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3785199808",
	},
},
}
