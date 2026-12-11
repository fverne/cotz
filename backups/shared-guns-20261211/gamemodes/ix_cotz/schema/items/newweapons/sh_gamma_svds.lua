ITEM.name = "SVDS"
ITEM.description = "SVDS, chambered for 7.62x54mmR."
ITEM.longdesc = "One of the most iconic sniper rifles despite not technically being a sniper rifle, the SVD was intended to provide precise, suppressive fire on enemy positions as well as pick off high value targets. However, this squad-level DMR was eventually pressed into service as a sniper by those with access to nothing else. Relatively light, precise and well-balanced, it unfortunately loses out to dedicated sniper rifles in performance. The SVDS is a compact version of the SVD using a foldable buttstock."
ITEM.category = "GAMMA Weapons (7.62x54mmR)"

ITEM.model = "models/cotz/gamma/world/w_svds.mdl"

ITEM.price = 44000
ITEM.width = 5
ITEM.height = 1
ITEM.unloadedweight = 4.400
ITEM.bulletweight = 0.022

ITEM.class = "cw_cotz_gamma_svds"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(10.46382, -232.18623, 1.50247),
	ang = Angle(0, 90, 0),
	fov = 12.195,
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
						["Model"] = "models/cotz/gamma/world/w_svds.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(15.072, -4.827, -2.216),
						["UniqueID"] = "1320977506",
						["Bone"] = "spine 2",
						["Name"] = "svds",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "5279943708",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_svds@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3842987646",
	},
},
}
