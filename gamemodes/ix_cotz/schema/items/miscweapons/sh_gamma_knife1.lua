ITEM.name = "NR-40 Scout Knife"
ITEM.description = "NR-40 Scout Knife, a melee weapon."
ITEM.longdesc = "A plain military scout knife with a clipped point and a wooden handle."
ITEM.category = "GAMMA Weapons (Melee)"

ITEM.model = "models/cotz/gamma/world/w_knife2.mdl"

ITEM.price = 4250
ITEM.width = 2
ITEM.height = 1
ITEM.weight = 0.45

ITEM.class = "cw_cotz_gamma_knife2"
ITEM.weaponCategory = "knife"
ITEM.noBusiness = true
ITEM.canAttach = false
ITEM.canRepair = false

ITEM.knifetier = 0
ITEM.isPoachKnife = true

ITEM.exRender = true
ITEM.iconCam = {
	pos = Vector(-2.31133, -203.41163, -0.50793),
	ang = Angle(0, 90, 0),
	fov = 3.156,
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
						["Angles"] = Angle(6.663, 15.271, -7.918),
						["Model"] = "models/cotz/gamma/world/w_knife2.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(11.487, -1.029, -4.411),
						["UniqueID"] = "2652968512",
						["Bone"] = "right thigh",
						["Name"] = "knife2",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3394764350",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_knife2@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4637738076",
	},
},
}
