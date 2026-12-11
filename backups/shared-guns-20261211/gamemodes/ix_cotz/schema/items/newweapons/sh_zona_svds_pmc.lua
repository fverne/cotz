ITEM.name = "SVDS PMC"
ITEM.description = "SVDS PMC, chambered for 7.62x54MMR."
ITEM.longdesc = "One of the most iconic sniper rifles despite not technically being a sniper rifle, the SVD was intended to provide precise, suppressive fire on enemy positions as well as pick off high value targets. However, this squad-level DMR was eventually pressed into service as a sniper by those with access to nothing else. Relatively light, precise and well-balanced, it unfortunately loses out to dedicated sniper rifles in performance. The SVDS is a compact version of the SVD using a foldable buttstock. This model has been extensively modified."
ITEM.category = "ZONA Weapons (7.62x54mmR)"

ITEM.model = "models/cotz/zona/svds_pmc/w_svds_pmc.mdl"

ITEM.price = 44000
ITEM.width = 5
ITEM.height = 1
ITEM.unloadedweight = 4.8
ITEM.bulletweight = 0.022

ITEM.class = "cw_cotz_zona_svds_pmc"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(7.05948, -205.34262, 1.21827),
	ang = Angle(0, 90, 0),
	fov = 12.240,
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
						["Model"] = "models/cotz/zona/svds_pmc/w_svds_pmc.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(11.707, -3.743, -2.898),
						["UniqueID"] = "4746828883",
						["Bone"] = "spine 2",
						["Name"] = "svds_pmc",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1862939693",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_svds_pmc@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2694573647",
	},
},
}
