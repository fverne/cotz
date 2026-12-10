ITEM.name = "M1 Carbine"
ITEM.description = "M1 Carbine, chambered for 5.56x45MM."
ITEM.longdesc = "The M1 Carbine is a semi-automatic Carbine rifle chambered in .30 Carbine cartridge, which in metrics is 7.62x33mm, with 15 rounds in the magazine. It was manufactured in 1942 and has been in service for years, until 1973. However, despite its end in 1973, a lot of these are still available over the world, mostly for paramilitary forces and the like. A lightweight, short-barrelled and easily manoeuvrable weapon, anyone including rookies can easily use this weapon and keep it for a long time."
ITEM.category = "ZONA Weapons (5.56x45mm)"

ITEM.model = "models/cotz/zona/m1carbine/w_m1carbine.mdl"

ITEM.price = 28500
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 2.4
ITEM.bulletweight = 0.01133

ITEM.class = "cw_cotz_zona_m1carbine"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(7.99749, -204.93061, 0.49054),
	ang = Angle(0, 90, 0),
	fov = 12.252,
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
						["Model"] = "models/cotz/zona/m1carbine/w_m1carbine.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(12.724, -4.157, -3.509),
						["UniqueID"] = "1052324869",
						["Bone"] = "spine 2",
						["Name"] = "m1carbine",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "5012184187",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_m1carbine@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4108723737",
	},
},
}
