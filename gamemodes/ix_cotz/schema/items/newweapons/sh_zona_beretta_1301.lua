ITEM.name = "Beretta 1301 Auto Shotgun"
ITEM.description = "Beretta 1301 Auto Shotgun, chambered for 12 Gauge."
ITEM.longdesc = "The Beretta 1301 is a gas-operated semi-automatic shotgun produced by Beretta, and imported by Beretta USA in the United States. The firearm has two separate designs. One is intended for tactical self-defense and law enforcement applications whereas the other is designed for target shooting sports."
ITEM.category = "ZONA Weapons (12 Gauge)"

ITEM.model = "models/cotz/zona/beretta_1301/w_beretta_1301.mdl"

ITEM.price = 11500
ITEM.width = 6
ITEM.height = 1
ITEM.unloadedweight = 4.13
ITEM.bulletweight = 0.045

ITEM.class = "cw_cotz_zona_beretta_1301"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(5.13102, -205.38305, -0.78891),
	ang = Angle(0, 90, 0),
	fov = 13.476,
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
						["Model"] = "models/cotz/zona/beretta_1301/w_beretta_1301.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(10.012, -3.767, -5.106),
						["UniqueID"] = "3177166370",
						["Bone"] = "spine 2",
						["Name"] = "beretta_1301",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2845466204",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_beretta_1301@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1999414334",
	},
},
}
