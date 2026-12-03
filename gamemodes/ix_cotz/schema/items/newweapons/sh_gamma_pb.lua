ITEM.name = "PB"
ITEM.description = "PB, chambered for 9x18mm."
ITEM.longdesc = "The PB (Pistolet Besshumnyj or Silent Pistol) was developed in 1967 for Spetsnaz units of the Soviet Army and KGB operatives. The pistol is based on a modified Makarov PM and features a unique integrated two-part suppressor that reduces bullet velocity to below subsonic levels."
ITEM.category = "GAMMA Weapons (9x18mm)"

ITEM.model = "models/cotz/gamma/world/w_pb.mdl"

ITEM.price = 1500
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 1.15
ITEM.bulletweight = 0.010666667

ITEM.class = "cw_cotz_gamma_pb"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(4.07324, -240.20306, 0.49237),
	ang = Angle(0, 90, 0),
	fov = 3.626,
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
						["Angles"] = Angle(-21.645, -95.326, -30.628),
						["Model"] = "models/cotz/gamma/world/w_pb.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-7.918, 7.537, 1.746),
						["UniqueID"] = "1840311058",
						["Bone"] = "pelvis",
						["Name"] = "pb",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4727513964",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_pb@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3286098190",
	},
},
}
