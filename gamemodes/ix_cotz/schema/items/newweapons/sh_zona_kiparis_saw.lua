ITEM.name = "OTs-02 Kiparis \"Saw\""
ITEM.description = "OTs-02 Kiparis \"Saw\", chambered for 9x18MM."
ITEM.longdesc = "A special modification for the southern frontiers of Duty. Ideal for clearing areas of packs of small mutants and engaging lightly armored enemies."
ITEM.category = "ZONA Weapons (9x18mm)"

ITEM.model = "models/cotz/zona/kiparis_saw/w_kiparis_saw.mdl"

ITEM.price = 6300
ITEM.width = 3
ITEM.height = 1
ITEM.unloadedweight = 1.6
ITEM.bulletweight = 0.01

ITEM.class = "cw_cotz_zona_kiparis_saw"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(-2.1479, -205.12088, -0.02958),
	ang = Angle(0, 90, 0),
	fov = 8.383,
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
						["Model"] = "models/cotz/zona/kiparis_saw/w_kiparis_saw.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(2.697, -4.109, -5.148),
						["UniqueID"] = "3103044676",
						["Bone"] = "spine 2",
						["Name"] = "kiparis_saw",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3439156282",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_kiparis_saw@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4339508824",
	},
},
}
