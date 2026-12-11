ITEM.name = "VSS \"Merc\""
ITEM.description = "VSS \"Merc\", chambered for 9x39MM."
ITEM.longdesc = "At the request of the Syndicate of Mercenaries, a team of enthusiastic scientists led by Professor Sakhorov was engaged in finalizing the prototype. To develop and conduct field trials, it took about 20 artifacts from gravitational anomalies. As a result, this allowed the Picatini bar to be installed on the receiver without loss of accuracy, as well as improved mechanics, which led to higher reliability indicators.."
ITEM.category = "ZONA Weapons (9x39mm)"

ITEM.model = "models/cotz/zona/vintorez_m2/w_vintorez_m2.mdl"

ITEM.price = 45000
ITEM.width = 5
ITEM.height = 1
ITEM.unloadedweight = 3
ITEM.bulletweight = 0.02467

ITEM.class = "cw_cotz_zona_vintorez_m2"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(11.2731, -204.41092, -1.10985),
	ang = Angle(0, 90, 0),
	fov = 11.161,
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
						["Model"] = "models/cotz/zona/vintorez_m2/w_vintorez_m2.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(16.162, -4.666, -4.727),
						["UniqueID"] = "3004447868",
						["Bone"] = "spine 2",
						["Name"] = "vintorez_m2",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3604796418",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_vintorez_m2@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4442230368",
	},
},
}
