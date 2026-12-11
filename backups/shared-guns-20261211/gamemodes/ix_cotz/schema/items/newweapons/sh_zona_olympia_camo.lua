ITEM.name = "Olympia (Camo)"
ITEM.description = "Olympia (Camo), chambered for 12 Gauge."
ITEM.longdesc = "The Olympia 72 was first manufactured in 1972. The Olympia 72's design originates from West Germany as Rottweil was part of the Dynamit Nobel group of companies based in Troisdorf, Germany. However, it was produced under Italian manufacture by Fratelli Gamba."
ITEM.category = "ZONA Weapons (12 Gauge)"

ITEM.model = "models/cotz/zona/olympia_camo/w_olympia_camo.mdl"

ITEM.price = 4400
ITEM.width = 6
ITEM.height = 1
ITEM.unloadedweight = 5.2
ITEM.bulletweight = 0.045

ITEM.class = "cw_cotz_zona_olympia_camo"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(13.46089, -207.53386, -7.36425),
	ang = Angle(0, 90, 0),
	fov = 11.389,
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
						["Model"] = "models/cotz/zona/olympia_camo/w_olympia_camo.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(18.994, -1.637, -10.766),
						["UniqueID"] = "1813712105",
						["Bone"] = "spine 2",
						["Name"] = "olympia_camo",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4703257751",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_olympia_camo@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3329244917",
	},
},
}
