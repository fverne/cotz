ITEM.name = "AR-15 HERA"
ITEM.description = "AR-15 HERA, chambered for 5.56x45mm."
ITEM.longdesc = "After most of Colt's patents for the Colt AR-15 expired in 1977, many firearm manufacturers began to produce copies of the Colt AR-15 under various names. Despite the patents expiring, Colt retained the trademark of the AR-15 and is the sole manufacturer able to label their firearms as so. The HERA is a deeply modernized variant created by Hera Arms."
ITEM.category = "GAMMA Weapons (5.56x45mm)"

ITEM.model = "models/cotz/gamma/world/w_ar15_freedom.mdl"

ITEM.price = 17000
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 3.150
ITEM.bulletweight = 0.011333333

ITEM.class = "cw_cotz_gamma_ar15_freedom"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(5.04989, -230.7652, 1.6329),
	ang = Angle(0, 90, 0),
	fov = 10.329,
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
						["Angles"] = Angle(6.329, -179.248, -178.796),
						["Model"] = "models/cotz/gamma/world/w_ar15_freedom.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(9.678, -5.035, -2.68),
						["UniqueID"] = "3072496400",
						["Bone"] = "spine 2",
						["Name"] = "ar15_freedom",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3545725806",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_ar15_freedom@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4251830540",
	},
},
}
