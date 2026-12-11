ITEM.name = "MSBS Grot C16A2"
ITEM.description = "MSBS Grot C16A2, chambered for 5.56x45MM."
ITEM.longdesc = "A Polish modular rifle with a polymer lower receiver and a long railed handguard."
ITEM.category = "ZONA Weapons (5.56x45mm)"

ITEM.model = "models/cotz/zona/grot/w_grot.mdl"

ITEM.price = 29000
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 4.01
ITEM.bulletweight = 0.01133

ITEM.class = "cw_cotz_zona_grot"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(-10.48008, -205.98634, -3.82378),
	ang = Angle(0, 90, 0),
	fov = 8.050,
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
						["Model"] = "models/cotz/zona/grot/w_grot.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-5.173, -3.426, -9.854),
						["UniqueID"] = "4684876475",
						["Bone"] = "spine 2",
						["Name"] = "grot",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1932821189",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_grot@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2643640487",
	},
},
}
