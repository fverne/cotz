ITEM.name = "PB (BAS Custom)"
ITEM.description = "PB (BAS Custom), chambered for 9x18mm."
ITEM.longdesc = "The PB (Pistolet Besshumnyj or Silent Pistol) was developed in 1967 for Spetsnaz units of the Soviet Army and KGB operatives. The pistol is based on a modified Makarov PM and features a unique integrated two-part suppressor that reduces bullet velocity to below subsonic levels."
ITEM.category = "GAMMA Weapons (9x18mm)"

ITEM.model = "models/cotz/gamma/world/pb_bas_custom.mdl"

ITEM.price = 1500
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 1.15
ITEM.bulletweight = 0.010666667

ITEM.class = "cw_cotz_gamma_pb_bas_custom"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(4.04992, -51.60845, 0.49126),
	ang = Angle(0, 90, 0),
	fov = 16.352,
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
						["Angles"] = Angle(-16.447, -95.444, -31.473),
						["Model"] = "models/cotz/gamma/world/pb_bas_custom.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-8.117, 7.463, 1.731),
						["UniqueID"] = "2441990653",
						["Bone"] = "pelvis",
						["Name"] = "pb_bas_custom",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4116924803",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_pb_bas_custom@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "5020646369",
	},
},
}
