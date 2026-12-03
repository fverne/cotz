ITEM.name = "RD 5.45 Custom \"ISG\" (5.56x45mm)"
ITEM.description = "RD 5.45 Custom \"ISG\" converted to fire 5.56x45mm ammunition."
ITEM.longdesc = "The conversion takes 5.56x45mm ammunition. Check the chambering before loading rounds intended for a standard RD 5.45 Custom \"ISG\"."
ITEM.category = "GAMMA Weapons (5.56x45mm)"

ITEM.model = "models/cotz/gamma/world/w_ak74_isg.mdl"

ITEM.price = 15000
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 3.05
ITEM.bulletweight = 0.011333333

ITEM.class = "cw_cotz_gamma_ak74_isg_556x45"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(4.54332, -204.4292, 0.3251),
	ang = Angle(0, 90, 0),
	fov = 9.640,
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
						["Model"] = "models/cotz/gamma/world/w_ak74_isg.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(9.334, -4.756, -3.731),
						["UniqueID"] = "642039626",
						["Bone"] = "spine 2",
						["Name"] = "ak74_isg",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1967350224",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_ak74_isg_556x45@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "688557647",
	},
},
}
