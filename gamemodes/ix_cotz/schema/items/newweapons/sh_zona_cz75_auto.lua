ITEM.name = "CZ-75 Automatic"
ITEM.description = "CZ-75 Automatic, chambered for 9x19MM."
ITEM.longdesc = "Developed by the Koucky brothers, this semi-automatic pistol was intended for the export market. The CZ-75 accumulated the best features from many preceding designs with the resulting pistol being aesthetically attractive, comfortable, accurate and reliable in operation."
ITEM.category = "ZONA Weapons (9x19mm)"

ITEM.model = "models/cotz/zona/cz75_auto/w_cz75_auto.mdl"

ITEM.price = 7500
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 1.12
ITEM.bulletweight = 0.012

ITEM.class = "cw_cotz_zona_cz75_auto"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(1.05525, -204.76954, -0.87495),
	ang = Angle(0, 90, 0),
	fov = 3.886,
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
						["Model"] = "models/cotz/zona/cz75_auto/w_cz75_auto.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-6.539, 4.823, 3.441),
						["UniqueID"] = "4009558755",
						["Bone"] = "pelvis",
						["Name"] = "cz75_auto",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2599684765",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_cz75_auto@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1154603263",
	},
},
}
