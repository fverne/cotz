ITEM.name = "SVD (Mk 1)"
ITEM.description = "SVD (Mk 1), chambered for 7.62x54MMR."
ITEM.longdesc = "Originally intended for designated marksmen in every basic Soviet infantry unit, the Dragunov SVD was not designed for specialised sniper teams. Relatively light for a sniper rifle but well-balanced and having semiautomatic fire, its precision is good but not exceptional. It has an effective range of up to 800 metres."
ITEM.category = "ZONA Weapons (7.62x54mmR)"

ITEM.model = "models/cotz/zona/svd_m1/w_svd_m1.mdl"

ITEM.price = 7350
ITEM.width = 3
ITEM.height = 1
ITEM.unloadedweight = 3.91
ITEM.bulletweight = 0.022

ITEM.class = "cw_cotz_zona_svd_m1"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(16.17473, -204.98703, 1.22877),
	ang = Angle(0, 90, 0),
	fov = 12.028,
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
						["Model"] = "models/cotz/zona/svd_m1/w_svd_m1.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(20.769, -3.98, -1.875),
						["UniqueID"] = "1715789077",
						["Bone"] = "spine 2",
						["Name"] = "svd_m1",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4331418987",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_svd_m1@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3432640265",
	},
},
}
