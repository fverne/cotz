ITEM.name = "Sako TRG-42"
ITEM.description = "Sako TRG-42, chambered for .338 Lapua."
ITEM.longdesc = "The TRG-42 is not an accurised version of an existing rifle, but was developed from the very beginning as a sniper rifle. Its consistent high accuracy and reliability have made it popular both in long-range competitions and military sniper operations."
ITEM.category = "ZONA Weapons (.338 Lapua)"

ITEM.model = "models/cotz/zona/trg/w_trg.mdl"

ITEM.price = 65000
ITEM.width = 6
ITEM.height = 1
ITEM.unloadedweight = 4.68
ITEM.bulletweight = 0.044

ITEM.class = "cw_cotz_zona_trg"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(15.47625, -205.59798, 1.78756),
	ang = Angle(0, 90, 0),
	fov = 15.120,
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
						["Model"] = "models/cotz/zona/trg/w_trg.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(20.006, -3.367, -1.41),
						["UniqueID"] = "1840986657",
						["Bone"] = "spine 2",
						["Name"] = "trg",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4726313567",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_trg@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3289387069",
	},
},
}
