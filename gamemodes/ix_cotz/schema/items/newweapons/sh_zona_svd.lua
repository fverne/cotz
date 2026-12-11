ITEM.name = "SVD"
ITEM.description = "SVD, chambered for 7.62x54MMR."
ITEM.longdesc = "Originally intended for designated marksmen in every basic Soviet infantry unit, the Dragunov SVD was not designed for specialised sniper teams. Relatively light for a sniper rifle but well-balanced and having semiautomatic fire, its precision is good but not exceptional. It has an effective range of up to 800 metres."
ITEM.category = "ZONA Weapons (7.62x54mmR)"

ITEM.model = "models/cotz/zona/svd/w_svd.mdl"

ITEM.price = 7350
ITEM.width = 6
ITEM.height = 1
ITEM.unloadedweight = 3.91
ITEM.bulletweight = 0.022

ITEM.class = "cw_cotz_zona_svd"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(13.84396, -205.44659, 1.03557),
	ang = Angle(0, 90, 0),
	fov = 14.968,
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
						["Model"] = "models/cotz/zona/svd/w_svd.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(18.469, -3.554, -2.334),
						["UniqueID"] = "4823307151",
						["Bone"] = "spine 2",
						["Name"] = "svd",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1265843185",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_svd@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2505116051",
	},
},
}
