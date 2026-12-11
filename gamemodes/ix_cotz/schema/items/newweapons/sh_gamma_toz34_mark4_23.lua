ITEM.name = "TOZ-34 \"Chimera Hunter\""
ITEM.description = "TOZ-34 \"Chimera Hunter\", chambered for 23x75mm."
ITEM.longdesc = "Intended for professional and amateur hunting, the TOZ-34 is an over/under double-barreled shotgun that acquired the state quality mark of the USSR. It is heavy, dependable and packs a punch. This peculiar TOZ-34 was modified to support larger rounds and features a red dot sight."
ITEM.category = "GAMMA Weapons (23x75mm)"

ITEM.model = "models/cotz/gamma/world/w_toz34_mark4_23.mdl"

ITEM.price = 9500
ITEM.width = 6
ITEM.height = 1
ITEM.unloadedweight = 3.9
ITEM.bulletweight = 0.045

ITEM.class = "cw_cotz_gamma_toz34_mark4_23"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(9.16339, -224.27382, -0.43909),
	ang = Angle(0, 90, 0),
	fov = 14.160,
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
						["Model"] = "models/cotz/gamma/world/w_toz34_mark4_23.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(14.002, -5.604, -4.273),
						["UniqueID"] = "4461296034",
						["Bone"] = "spine 2",
						["Name"] = "toz34_mark4_23",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1578050012",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_toz34_mark4_23@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2947867582",
	},
},
}
