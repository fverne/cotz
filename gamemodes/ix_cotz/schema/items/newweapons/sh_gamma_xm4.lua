ITEM.name = "CAR-15"
ITEM.description = "CAR-15, chambered for 5.56x45mm."
ITEM.longdesc = "An early short AR-pattern carbine with a slim barrel and a fixed carrying handle."
ITEM.category = "GAMMA Weapons (5.56x45mm)"

ITEM.model = "models/cotz/gamma/world/w_xm4.mdl"

ITEM.price = 31500
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 2.94
ITEM.bulletweight = 0.011333333

ITEM.class = "cw_cotz_gamma_xm4"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(4.06071, -149.77584, 1.30792),
	ang = Angle(0, 90, 0),
	fov = 11.464,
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
						["Model"] = "models/cotz/gamma/world/w_xm4.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(8.73, -4.943, -3.114),
						["UniqueID"] = "2576891247",
						["Bone"] = "spine 2",
						["Name"] = "xm4",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3982546193",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_xm4@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4886564723",
	},
},
}
