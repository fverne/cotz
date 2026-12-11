ITEM.name = "Vepr-12 \"Hammer\""
ITEM.description = "Vepr-12 \"Hammer\", chambered for 12 Gauge."
ITEM.longdesc = "Conceived for the Russian military and law enforcement market, with civilian applications ranging from hunting to self-defense and competition, the Vepr-12 is a multi-purpose, semi-automatic shotgun patterned after Kalashnikov rifles and built on the heavy RPK light machine gun receiver. With its fixed open port gas system, the Vepr-12 can effectively cycle a multitude of 12-gauge loads, making it a highly versatile semi-automatic shotgun."
ITEM.category = "ZONA Weapons (12 Gauge)"

ITEM.model = "models/cotz/zona/vepr/w_vepr.mdl"

ITEM.price = 23500
ITEM.width = 6
ITEM.height = 1
ITEM.unloadedweight = 4.3
ITEM.bulletweight = 0.045

ITEM.class = "cw_cotz_zona_vepr"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(7.09475, -204.88579, -1.84578),
	ang = Angle(0, 90, 0),
	fov = 18.764,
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
						["Model"] = "models/cotz/zona/vepr/w_vepr.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(12.086, -4.259, -5.929),
						["UniqueID"] = "1488903528",
						["Bone"] = "spine 2",
						["Name"] = "vepr",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "5045368086",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_vepr@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3809210228",
	},
},
}
