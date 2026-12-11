ITEM.name = "AK-105 \"Shakal\""
ITEM.description = "AK-105 \"Shakal\", chambered for 5.45x39mm."
ITEM.longdesc = "A carbine version of the AK-74M rifle, the AK-105, like the AK-104, features a shortened barrel and is ideal for close quarters combat. The rifle is designed with modern and composite materials to significantly reduce weight and improve accuracy. This model has been extensively modified."
ITEM.category = "GAMMA Weapons (5.45x39mm)"

ITEM.model = "models/cotz/gamma/world/w_ak105_shakal.mdl"

ITEM.price = 14500
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 4.510
ITEM.bulletweight = 0.010666667

ITEM.class = "cw_cotz_gamma_ak105_shakal"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(5.63634, -203.60466, -0.93099),
	ang = Angle(0, 90, 0),
	fov = 9.263,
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
						["Model"] = "models/cotz/gamma/world/w_ak105_shakal.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(10.549, -5.54, -5.153),
						["UniqueID"] = "4581914891",
						["Bone"] = "spine 2",
						["Name"] = "ak105_shakal",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1960812917",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_ak105_shakal@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2865062679",
	},
},
}
