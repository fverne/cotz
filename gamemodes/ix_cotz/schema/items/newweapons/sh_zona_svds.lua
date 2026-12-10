ITEM.name = "SVDS"
ITEM.description = "SVDS, chambered for 7.62x54MMR."
ITEM.longdesc = "One of the most iconic sniper rifles despite not technically being a sniper rifle, the SVD was intended to provide precise, suppressive fire on enemy positions as well as pick off high value targets. However, this squad-level DMR was eventually pressed into service as a sniper by those with access to nothing else. Relatively light, precise and well-balanced, it unfortunately loses out to dedicated sniper rifles in performance. The SVDS is a compact version of the SVD using a foldable buttstock."
ITEM.category = "ZONA Weapons (7.62x54mmR)"

ITEM.model = "models/cotz/zona/svds/w_svds.mdl"

ITEM.price = 44000
ITEM.width = 6
ITEM.height = 1
ITEM.unloadedweight = 4.4
ITEM.bulletweight = 0.022

ITEM.class = "cw_cotz_zona_svds"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(16.74409, -204.87524, 1.15825),
	ang = Angle(0, 90, 0),
	fov = 11.690,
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
						["Model"] = "models/cotz/zona/svds/w_svds.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(21.344, -4.085, -1.88),
						["UniqueID"] = "1818320125",
						["Bone"] = "spine 2",
						["Name"] = "svds",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4707628163",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_svds@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3324931809",
	},
},
}
