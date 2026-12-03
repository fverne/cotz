ITEM.name = "PP-19 Bizon"
ITEM.description = "PP-19 Bizon, chambered for 9x18mm."
ITEM.longdesc = "Developed at the request of the Russian Ministry of Internal Affairs for counter-terrorist and law enforcement units that needed a lightweight weapon capable of fast and accurate fire at close ranges. The Bizon is most notable for it's distinctive under-barrel helical magazine."
ITEM.category = "GAMMA Weapons (9x18mm)"

ITEM.model = "models/cotz/gamma/world/bizon.mdl"

ITEM.price = 16000
ITEM.width = 3
ITEM.height = 1
ITEM.unloadedweight = 2.3
ITEM.bulletweight = 0.010666667

ITEM.class = "cw_cotz_gamma_bizon"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(4.07399, -273.87775, 2.01049),
	ang = Angle(0, 90, 0),
	fov = 6.111,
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
						["Model"] = "models/cotz/gamma/world/bizon.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(8.747, -5.546, -2.073),
						["UniqueID"] = "1508514156",
						["Bone"] = "spine 2",
						["Name"] = "bizon",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "5067702546",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_bizon@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3753198448",
	},
},
}
