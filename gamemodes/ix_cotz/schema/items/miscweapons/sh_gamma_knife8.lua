ITEM.name = "Kukri"
ITEM.description = "Kukri, a melee weapon."
ITEM.longdesc = "The kukri's forward-curved blade puts its weight near the tip, so each cut chops like a small axe."
ITEM.category = "GAMMA Weapons (Melee)"

ITEM.model = "models/cotz/gamma/world/w_knife8.mdl"

ITEM.price = 111550
ITEM.width = 2
ITEM.height = 1
ITEM.weight = 1.9

ITEM.class = "cw_cotz_gamma_knife8"
ITEM.weaponCategory = "knife"
ITEM.noBusiness = true
ITEM.canAttach = false
ITEM.canRepair = false

ITEM.knifetier = 4
ITEM.isPoachKnife = true

ITEM.exRender = true
ITEM.iconCam = {
	pos = Vector(4.97526, -206.66768, -1.61429),
	ang = Angle(0, 90, 0),
	fov = 7.373,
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
						["Model"] = "models/cotz/gamma/world/w_knife8.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(3.688, 0.342, -2.922),
						["UniqueID"] = "4338015502",
						["Bone"] = "right thigh",
						["Name"] = "knife8",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1718105456",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_knife8@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3091066642",
	},
},
}
