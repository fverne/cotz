ITEM.name = "SV98"
ITEM.description = "SV98, chambered for 7.62x54mmR."
ITEM.longdesc = "The SV-98 is a Russian-made sniper rifle that was based on a civillian sport shooting rifle by Izhmash.\nAccording to the manufacturer, the rifle can be used to engage targets up to 1000 meters. But that requires match ammunition, which is hard to find in the Zone.\nEven without a sight or suppressor, the rifle is a substantial load."
ITEM.category = "GAMMA Weapons (7.62x54mmR)"

ITEM.model = "models/cotz/gamma/world/w_sv98.mdl"

ITEM.price = 38500
ITEM.width = 6
ITEM.height = 1
ITEM.unloadedweight = 6.2
ITEM.bulletweight = 0.022

ITEM.class = "cw_cotz_gamma_sv98"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(11.23982, -242.28677, 3.1491),
	ang = Angle(0, 90, 0),
	fov = 12.467,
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
						["Model"] = "models/cotz/gamma/world/w_sv98.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(15.663, -5.016, -0.489),
						["UniqueID"] = "3601418230",
						["Bone"] = "spine 2",
						["Name"] = "sv98",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2999963528",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_sv98@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1559631338",
	},
},
}
