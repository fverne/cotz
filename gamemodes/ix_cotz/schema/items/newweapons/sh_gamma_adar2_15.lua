ITEM.name = "ADAR 2-15"
ITEM.description = "ADAR 2-15, chambered for 5.56x45mm."
ITEM.longdesc = "A Russian civilian carbine produced in St. Petersburg and based on the design of the AR-15. As in the case of many other companies that make AR-15s, ADAR doesn't actually manufacture these rifles but rather assembles them from parts sourced from a variety of manufacturers."
ITEM.category = "GAMMA Weapons (5.56x45mm)"

ITEM.model = "models/cotz/gamma/world/w_adar2_15.mdl"

ITEM.price = 17000
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 2.880
ITEM.bulletweight = 0.011333333

ITEM.class = "cw_cotz_gamma_adar2_15"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(5.57379, -191.35078, 2.03723),
	ang = Angle(0, 90, 0),
	fov = 11.027,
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
						["Model"] = "models/cotz/gamma/world/w_adar2_15.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(10.268, -4.735, -3.283),
						["UniqueID"] = "3382781334",
						["Bone"] = "spine 2",
						["Name"] = "adar2_15",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2648174056",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_adar2_15@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1877882762",
	},
},
}
