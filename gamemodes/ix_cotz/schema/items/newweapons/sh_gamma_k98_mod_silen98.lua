ITEM.name = "Karabiner 98k Forester mk.2 [Kit #2]"
ITEM.description = "Karabiner 98k Forester mk.2 [Kit #2], chambered for 7.92x33mm."
ITEM.longdesc = "A directly-modified version of the WWII German sniper rifle Mauser Karabiner 98k. The wooden stock was replaced with a more ergonomic polymer one. The rifle is equipped with an excellent sniper scope manufactured by MARCH, Japan."
ITEM.category = "GAMMA Weapons (7.92x33mm)"

ITEM.model = "models/cotz/gamma/world/w_k98_mauser_kit.mdl"

ITEM.price = 19000
ITEM.width = 6
ITEM.height = 1
ITEM.unloadedweight = 4.200
ITEM.bulletweight = 0.037

ITEM.class = "cw_cotz_gamma_k98_mod_silen98"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(11.31462, -279.50975, 2.15205),
	ang = Angle(0, 90, 0),
	fov = 11.776,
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
						["Model"] = "models/cotz/gamma/world/w_k98_mauser_kit.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(15.849, -5.152, -1.469),
						["UniqueID"] = "4799772998",
						["Bone"] = "spine 2",
						["Name"] = "k98_mod_silen98",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1239114040",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_k98_mod_silen98@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2479465306",
	},
},
}
