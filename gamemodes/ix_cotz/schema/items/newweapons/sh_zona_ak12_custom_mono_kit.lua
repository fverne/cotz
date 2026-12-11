ITEM.name = "AK12 Monolith Upgraded"
ITEM.description = "AK12 Monolith Upgraded, chambered for 5.45x39MM."
ITEM.longdesc = "A rare stuff. Modified version of AK-12 Monolith. Mainly used by the Monolithh fuction. Has several modes of firing: automatic, single and, three rounds. Thanks to the new trigger group, it is a more advanced and powerful weapon than the original. Increased rate of fire and improved balancing.\nThis is irreversible upgrade."
ITEM.category = "ZONA Weapons (5.45x39mm)"

ITEM.model = "models/cotz/zona/ak12_custom_mono_kit/w_ak12_custom_mono_kit.mdl"

ITEM.price = 24000
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 3.655
ITEM.bulletweight = 0.01067

ITEM.class = "cw_cotz_zona_ak12_custom_mono_kit"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(8.15166, -204.99989, -0.52924),
	ang = Angle(0, 90, 0),
	fov = 10.972,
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
						["Model"] = "models/cotz/zona/ak12_custom_mono_kit/w_ak12_custom_mono_kit.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(12.99, -4.106, -4.507),
						["UniqueID"] = "2532773184",
						["Bone"] = "spine 2",
						["Name"] = "ak12_custom_mono_kit",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4076995902",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_ak12_custom_mono_kit@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4775493468",
	},
},
}
