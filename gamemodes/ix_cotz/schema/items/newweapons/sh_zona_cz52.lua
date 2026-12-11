ITEM.name = "CZ 52"
ITEM.description = "CZ 52, chambered for 7.62x25MM."
ITEM.longdesc = "The CZ 52 (also known by the Czechoslovak military designations vz. 52, for (vz. - vzor = model) \"model of 1952\", and CZ 482) is a semi-automatic pistol designed by two brothers, Jan and Jaroslav Kratochvil, in the early 1950s for the Czechoslovak military. Around 200,000 vz. 52s were made by Ceska Zbrojovka in Strakonice from 1952 to 1954. Before standardizing on the 7.62x25mm vz. 52, the Czechoslovak military used several domestic and foreign pistol models in three different calibers."
ITEM.category = "ZONA Weapons (7.62x25mm)"

ITEM.model = "models/cotz/zona/cz52/w_cz52.mdl"

ITEM.price = 800
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 0.95
ITEM.bulletweight = 0.01063

ITEM.class = "cw_cotz_zona_cz52"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(1.07787, -204.84412, -0.51199),
	ang = Angle(0, 90, 0),
	fov = 3.327,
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
						["Angles"] = Angle(-21.647, -95.327, -30.627),
						["Model"] = "models/cotz/zona/cz52/w_cz52.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-6.669, 4.727, 3.107),
						["UniqueID"] = "3326556052",
						["Bone"] = "pelvis",
						["Name"] = "cz52",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2721177578",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_cz52@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1821648264",
	},
},
}
