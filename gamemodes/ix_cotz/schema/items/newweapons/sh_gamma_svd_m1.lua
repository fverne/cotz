ITEM.name = "SVD (Mk 1)"
ITEM.description = "SVD (Mk 1), chambered for 7.62x54mmR."
ITEM.longdesc = "One of the most iconic sniper rifles despite not technically being a sniper rifle, the SVD was intended to provide precise, suppressive fire on enemy positions as well as pick off high value targets. However, this squad-level DMR was eventually pressed into service as a sniper by those with access to nothing else. Relatively light, precise and well-balanced, it unfortunately loses out to dedicated sniper rifles in performance."
ITEM.category = "GAMMA Weapons (7.62x54mmR)"

ITEM.model = "models/cotz/gamma/world/w_svd_m1.mdl"

ITEM.price = 44000
ITEM.width = 6
ITEM.height = 1
ITEM.unloadedweight = 3.91
ITEM.bulletweight = 0.022

ITEM.class = "cw_cotz_gamma_svd_m1"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(16.36395, -318.82289, 3.15711),
	ang = Angle(0, 90, 0),
	fov = 12.001,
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
						["Model"] = "models/cotz/gamma/world/w_svd_m1.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(16.904, -4.154, -1.638),
						["UniqueID"] = "4922071261",
						["Bone"] = "spine 2",
						["Name"] = "svd_m1",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1100497059",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_svd_m1@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2402157249",
	},
},
}
