ITEM.name = "Ithaca M37 \"Defense\""
ITEM.description = "Ithaca M37 \"Defense\", chambered for 12 Gauge."
ITEM.longdesc = "The Defense is a variant of the Ithaca M37, which adds an extended magazine, giving room for 3 more shells, making it a 7-round in total. It also uses polymer instead of wood, with a stainless steel finish, this should further improve its already-great reliability and reduce overall weight just a bit more."
ITEM.category = "ZONA Weapons (12 Gauge)"

ITEM.model = "models/cotz/zona/ithacam37_mag/w_ithacam37_mag.mdl"

ITEM.price = 8000
ITEM.width = 6
ITEM.height = 1
ITEM.unloadedweight = 2.89
ITEM.bulletweight = 0.045

ITEM.class = "cw_cotz_zona_ithacam37_mag"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(3.78859, -204.75746, -1.10408),
	ang = Angle(0, 90, 0),
	fov = 13.697,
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
						["Model"] = "models/cotz/zona/ithacam37_mag/w_ithacam37_mag.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(8.72, -4.416, -5.554),
						["UniqueID"] = "5007495834",
						["Bone"] = "spine 2",
						["Name"] = "ithacam37_mag",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1048689380",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_ithacam37_mag@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2418247814",
	},
},
}
