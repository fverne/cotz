ITEM.name = "6h4 Bayonet"
ITEM.description = "6h4 Bayonet, a melee weapon."
ITEM.longdesc = "The 6Kh4 bayonet's scabbard can be locked to the blade to form a wire cutter."
ITEM.category = "GAMMA Weapons (Melee)"

ITEM.model = "models/cotz/gamma/world/w_knife.mdl"

ITEM.price = 4250
ITEM.width = 2
ITEM.height = 1
ITEM.weight = 0.45

ITEM.class = "cw_cotz_gamma_knife"
ITEM.weaponCategory = "knife"
ITEM.noBusiness = true
ITEM.canAttach = false
ITEM.canRepair = false

ITEM.knifetier = 1
ITEM.isPoachKnife = true

ITEM.exRender = true
ITEM.iconCam = {
	pos = Vector(-2.35393, -183.60398, -0.60767),
	ang = Angle(0, 90, 0),
	fov = 3.246,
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
						["Model"] = "models/cotz/gamma/world/w_knife.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(11.486, -0.83, -4.342),
						["UniqueID"] = "1266034165",
						["Bone"] = "right thigh",
						["Name"] = "knife",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4823117195",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_knife@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4046010345",
	},
},
}
