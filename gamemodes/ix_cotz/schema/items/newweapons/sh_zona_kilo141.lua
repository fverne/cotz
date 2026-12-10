ITEM.name = "Heckler & Koch \"HK433\""
ITEM.description = "Heckler & Koch \"HK433\", chambered for 5.56x45MM."
ITEM.longdesc = "This weapon combines the features of the G36 and HK416 assault rifles, utilizing the short-stroke gas system from the G36 and the HK416-style lower receiver, as well as a quick-release barrel. The receiver consists of two parts - upper receiver and lower receiver. The barrel is locked by rotating the bolt."
ITEM.category = "ZONA Weapons (5.56x45mm)"

ITEM.model = "models/cotz/zona/kilo141/w_kilo141.mdl"

ITEM.price = 24900
ITEM.width = 4
ITEM.height = 2
ITEM.unloadedweight = 3.25
ITEM.bulletweight = 0.01133

ITEM.class = "cw_cotz_zona_kilo141"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(5.62624, -205.05012, -1.9194),
	ang = Angle(0, 90, 0),
	fov = 8.394,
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
						["Model"] = "models/cotz/zona/kilo141/w_kilo141.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(10.633, -4.115, -6.167),
						["UniqueID"] = "2837047212",
						["Bone"] = "spine 2",
						["Name"] = "kilo141",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3168743378",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_kilo141@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4609865136",
	},
},
}
