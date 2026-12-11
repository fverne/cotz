ITEM.name = "Mauser 98k Forester mk.1"
ITEM.description = "Mauser 98k Forester mk.1, chambered for 7.92x33mm."
ITEM.longdesc = "A directly-modified version of the WWII German sniper rifle Mauser Karabiner 98k. The wooden stock was replaced with a more ergonomic polymer one. The rifle is equipped with an excellent sniper scope manufactured by MARCH, Japan."
ITEM.category = "GAMMA Weapons (7.92x33mm)"

ITEM.model = "models/cotz/gamma/world/w_k98_mod.mdl"

ITEM.price = 19000
ITEM.width = 6
ITEM.height = 1
ITEM.unloadedweight = 4.1
ITEM.bulletweight = 0.037

ITEM.class = "cw_cotz_gamma_k98_mod"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(10.38896, -231.80967, 2.11593),
	ang = Angle(0, 90, 0),
	fov = 11.373,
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
						["Model"] = "models/cotz/gamma/world/w_k98_mod.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(14.931, -4.936, -1.612),
						["UniqueID"] = "3301351491",
						["Bone"] = "spine 2",
						["Name"] = "k98_mod",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2695591997",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_k98_mod@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1863952991",
	},
},
}
