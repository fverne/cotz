ITEM.name = "PP-19-01 Vityaz (9x18mm)"
ITEM.description = "PP-19-01 Vityaz converted to fire 9x18mm ammunition."
ITEM.longdesc = "The conversion takes 9x18mm ammunition. Check the chambering before loading rounds intended for a standard PP-19-01 Vityaz."
ITEM.category = "GAMMA Weapons (9x18mm)"

ITEM.model = "models/cotz/zona/vityaz/w_vityaz.mdl"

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
	pos = Vector(8.56147, -207.34248, -4.80593),
	ang = Angle(0, 90, 0),
	fov = 8.422,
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
						["Model"] = "models/cotz/zona/vityaz/w_vityaz.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(13.844, -1.842, -8.76),
						["UniqueID"] = "2222711813",
						["Bone"] = "spine 2",
						["Name"] = "vityaz",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3765775483",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_vityaz_9x18@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "5071894041",
	},
},
}
