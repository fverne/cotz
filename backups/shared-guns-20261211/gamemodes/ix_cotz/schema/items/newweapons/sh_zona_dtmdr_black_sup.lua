ITEM.name = "Desert Tech MDR 7.62x51 (Suppressed)"
ITEM.description = "Desert Tech MDR 7.62x51 (Suppressed), chambered for 7.62x51MM."
ITEM.longdesc = "The black MDR keeps its magazine behind the grip and ejects forward, away from the shooter's face."
ITEM.category = "ZONA Weapons (7.62x51mm)"

ITEM.model = "models/cotz/zona/dtmdr_black_sup/w_dtmdr_black_sup.mdl"

ITEM.price = 40000
ITEM.width = 5
ITEM.height = 1
ITEM.unloadedweight = 4.62
ITEM.bulletweight = 0.02533

ITEM.class = "cw_cotz_zona_dtmdr_black_sup"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(8.06051, -205.11358, -1.46227),
	ang = Angle(0, 90, 0),
	fov = 6.983,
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
						["Model"] = "models/cotz/zona/dtmdr_black_sup/w_dtmdr_black_sup.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(13.001, -4.011, -5.446),
						["UniqueID"] = "1363277282",
						["Bone"] = "spine 2",
						["Name"] = "dtmdr_black_sup",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "5187771804",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_dtmdr_black_sup@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3951880190",
	},
},
}
