ITEM.name = "PP-19-01 Vityaz (9x18mm)"
ITEM.description = "PP-19-01 Vityaz converted to fire 9x18mm ammunition."
ITEM.longdesc = "The conversion takes 9x18mm ammunition. Check the chambering before loading rounds intended for a standard PP-19-01 Vityaz."
ITEM.category = "GAMMA Weapons (9x18mm)"

ITEM.model = "models/cotz/gamma/world/w_vityaz.mdl"

ITEM.price = 17500
ITEM.width = 3
ITEM.height = 2
ITEM.unloadedweight = 2.88
ITEM.bulletweight = 0.010666667

ITEM.class = "cw_cotz_gamma_vityaz_9x18"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = true
ITEM.validAttachments = {"md_eotech", "md_acog", "md_tundra9mm"}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(-3.73267, -243.29888, 4.80072),
	ang = Angle(0, 90, 0),
	fov = 9,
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
						["Angles"] = Angle(4.247, -179.51, -179.139),
						["Model"] = "models/cotz/gamma/world/w_vityaz.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(7.444, -5.419, -3.968),
						["UniqueID"] = "3432288481",
						["Bone"] = "spine 2",
						["Name"] = "vityaz",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3616498962",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_vityaz_9x18@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2868667522",
	},
},
}
