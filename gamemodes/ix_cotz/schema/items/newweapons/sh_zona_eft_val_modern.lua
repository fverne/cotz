ITEM.name = "AS VAL (Modern)"
ITEM.description = "AS VAL (Modern), chambered for 9x39MM."
ITEM.longdesc = "AS VAL (Avtomat Specialniy VAL - \"Special Automatic rifle VAL\") is a silenced automatic rifle with an integral suppressor designed for special forces units. Developed in TsNIITochMash and based on the VSS Vintorez platform."
ITEM.category = "ZONA Weapons (9x39mm)"

ITEM.model = "models/cotz/zona/eft_val_modern/w_eft_val_modern.mdl"

ITEM.price = 45000
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 2.5
ITEM.bulletweight = 0.02467

ITEM.class = "cw_cotz_zona_eft_val_modern"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(7.76034, -208.0892, -5.40505),
	ang = Angle(0, 90, 0),
	fov = 7.831,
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
						["Model"] = "models/cotz/zona/eft_val_modern/w_eft_val_modern.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(13.106, -1.118, -9.459),
						["UniqueID"] = "2542397481",
						["Bone"] = "spine 2",
						["Name"] = "eft_val_modern",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4084150359",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_eft_val_modern@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4787073589",
	},
},
}
