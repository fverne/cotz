ITEM.name = "AK-101 \"Swamp Thing\""
ITEM.description = "AK-101 \"Swamp Thing\", chambered for 5.56x45mm."
ITEM.longdesc = "A carbine version of the AK-74M rifle, the AK-105, like the AK-104, features a shortened barrel and is ideal for close quarters combat. The rifle is designed with modern and composite materials to significantly reduce weight and improve accuracy. A monster of a weapon, the \"Swamp Thing\" is fitted with an Elcan scope, side-mounted sight, laser module, extended magazine and a collection of additional alterations to make this weapon handle like a dream."
ITEM.category = "GAMMA Weapons (5.56x45mm)"

ITEM.model = "models/cotz/gamma/world/w_ak105_swamp.mdl"

ITEM.price = 17000
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 4.670
ITEM.bulletweight = 0.011333333

ITEM.class = "cw_cotz_gamma_ak105_swamp"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(5.64731, -203.60505, -1.01026),
	ang = Angle(0, 90, 0),
	fov = 9.280,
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
						["Model"] = "models/cotz/gamma/world/w_ak105_swamp.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(10.569, -5.541, -5.231),
						["UniqueID"] = "3894268052",
						["Bone"] = "spine 2",
						["Name"] = "ak105_swamp",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2085832938",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_ak105_swamp@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1383135880",
	},
},
}
