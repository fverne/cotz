ITEM.name = "AK Alfa (5.56x45mm)"
ITEM.description = "AK Alfa converted to fire 5.56x45mm ammunition."
ITEM.longdesc = "The conversion takes 5.56x45mm ammunition. Check the chambering before loading rounds intended for a standard AK Alfa."
ITEM.category = "GAMMA Weapons (5.56x45mm)"

ITEM.model = "models/cotz/gamma/world/w_akm_alfa.mdl"

ITEM.price = 19250
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 3.65
ITEM.bulletweight = 0.011333333

ITEM.class = "cw_cotz_gamma_akm_alfa_556x45"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(5.88671, -203.65294, 0.19413),
	ang = Angle(0, 90, 0),
	fov = 10.440,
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
						["Model"] = "models/cotz/gamma/world/w_akm_alfa.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(10.689, -5.523, -3.751),
						["UniqueID"] = "610985995",
						["Bone"] = "spine 2",
						["Name"] = "akm_alfa",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1105934571",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_akm_alfa_556x45@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2756048672",
	},
},
}
