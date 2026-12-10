ITEM.name = "SPAS-12 (Custom)"
ITEM.description = "SPAS-12 (Custom), chambered for 12 Gauge."
ITEM.longdesc = "The SPAS-12 is a dual-mode shotgun, designed for combat and anti-riot measures. It is employed by many special military and police units around the world. With its distinctive heat shield and folding stock, the SPAS-12 is an iconic firearm. Notable for its reliability and tactical flexibility. Despite its heavy weight, complex mechanism and considerable cost, it is in demand in the Zone due to its effectiveness against mutants."
ITEM.category = "ZONA Weapons (12 Gauge)"

ITEM.model = "models/cotz/zona/spas12_custom/w_spas12_custom.mdl"

ITEM.price = 14000
ITEM.width = 5
ITEM.height = 1
ITEM.unloadedweight = 4.13
ITEM.bulletweight = 0.045

ITEM.class = "cw_cotz_zona_spas12_custom"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(2.66068, -205.19742, -1.11007),
	ang = Angle(0, 90, 0),
	fov = 9.166,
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
						["Model"] = "models/cotz/zona/spas12_custom/w_spas12_custom.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(7.595, -3.991, -5.693),
						["UniqueID"] = "4353650025",
						["Bone"] = "spine 2",
						["Name"] = "spas12_custom",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1736090903",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_spas12_custom@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3108790133",
	},
},
}
