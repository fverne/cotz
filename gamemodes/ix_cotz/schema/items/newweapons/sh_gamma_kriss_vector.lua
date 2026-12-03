ITEM.name = "KRISS Vector"
ITEM.description = "KRISS Vector, chambered for .45 ACP."
ITEM.longdesc = "A boxy .45 submachine gun whose bolt travels down into the frame behind the magazine."
ITEM.category = "GAMMA Weapons (.45 ACP)"

ITEM.model = "models/cotz/gamma/world/w_kriss_vector.mdl"

ITEM.price = 14700
ITEM.width = 3
ITEM.height = 2
ITEM.unloadedweight = 2.78
ITEM.bulletweight = 0.020714286

ITEM.class = "cw_cotz_gamma_kriss_vector"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(1.46564, -203.73381, -1.33662),
	ang = Angle(0, 90, 0),
	fov = 7.742,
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
						["Model"] = "models/cotz/gamma/world/w_kriss_vector.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(6.448, -5.474, -6.019),
						["UniqueID"] = "2853497191",
						["Bone"] = "spine 2",
						["Name"] = "kriss_vector",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3185324313",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_kriss_vector@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4559860603",
	},
},
}
