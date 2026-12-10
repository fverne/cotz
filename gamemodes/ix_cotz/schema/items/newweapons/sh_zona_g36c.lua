ITEM.name = "G36C"
ITEM.description = "G36C, chambered for 5.56x45MM."
ITEM.longdesc = "The short fore-end keeps the rifle easy to bring around a corner. Its optic sits high above the receiver and gives the shooter a clear sight picture over the handguard."
ITEM.category = "ZONA Weapons (5.56x45mm)"

ITEM.model = "models/cotz/zona/g36c/w_g36c.mdl"

ITEM.price = 24900
ITEM.width = 4
ITEM.height = 2
ITEM.unloadedweight = 2.82
ITEM.bulletweight = 0.01133

ITEM.class = "cw_cotz_zona_g36c"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(13.10519, -205.13528, 0.45567),
	ang = Angle(0, 90, 0),
	fov = 9.518,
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
						["Model"] = "models/cotz/zona/g36c/w_g36c.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(17.802, -3.886, -2.985),
						["UniqueID"] = "5200308050",
						["Bone"] = "spine 2",
						["Name"] = "g36c",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1375448876",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_g36c@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2074703182",
	},
},
}
