ITEM.name = "SVD"
ITEM.description = "SVD, chambered for 7.62x54mmR."
ITEM.longdesc = "One of the most iconic sniper rifles despite not technically being a sniper rifle, the SVD was intended to provide precise, suppressive fire on enemy positions as well as pick off high value targets. However, this squad-level DMR was eventually pressed into service as a sniper by those with access to nothing else. Relatively light, precise and well-balanced, it unfortunately loses out to dedicated sniper rifles in performance."
ITEM.category = "GAMMA Weapons (7.62x54mmR)"

ITEM.model = "models/cotz/gamma/world/svd.mdl"

ITEM.price = 44000
ITEM.width = 6
ITEM.height = 1
ITEM.unloadedweight = 3.91
ITEM.bulletweight = 0.022

ITEM.class = "cw_cotz_gamma_svd"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(13.09517, -255.13649, 2.52646),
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
						["Angles"] = Angle(4.247, -179.51, -179.139),
						["Model"] = "models/cotz/gamma/world/svd.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(17.702, -5.116, -0.896),
						["UniqueID"] = "4719047544",
						["Bone"] = "spine 2",
						["Name"] = "svd",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1832000262",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_svd@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2744379748",
	},
},
}
