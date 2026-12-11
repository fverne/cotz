ITEM.name = "AR-15 HERA"
ITEM.description = "AR-15 HERA, chambered for 5.56x45MM."
ITEM.longdesc = "After most of Colt's patents for the Colt AR-15 expired in 1977, many firearm manufacturers began to produce copies of the Colt AR-15 under various names. Despite the patents expiring, Colt retained the trademark of the AR-15 and is the sole manufacturer able to label their firearms as so. The HERA is a deeply modernized variant created by Hera Arms."
ITEM.category = "ZONA Weapons (5.56x45mm)"

ITEM.model = "models/cotz/zona/ar15_freedom/w_ar15_freedom.mdl"

ITEM.price = 17000
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 3.15
ITEM.bulletweight = 0.01133

ITEM.class = "cw_cotz_zona_ar15_freedom"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(-0.69873, -205.07595, 0.98128),
	ang = Angle(0, 90, 0),
	fov = 10.454,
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
						["Model"] = "models/cotz/zona/ar15_freedom/w_ar15_freedom.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(4.026, -4.115, -3.982),
						["UniqueID"] = "5233455192",
						["Bone"] = "spine 2",
						["Name"] = "ar15_freedom",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1275652134",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_ar15_freedom@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2174425668",
	},
},
}
