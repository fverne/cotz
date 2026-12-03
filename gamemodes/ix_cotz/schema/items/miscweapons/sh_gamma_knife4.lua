ITEM.name = "Spetsnaz Switchblade"
ITEM.description = "Spetsnaz Switchblade, a melee weapon."
ITEM.longdesc = "A spring-assisted folding blade that locks open with a click."
ITEM.category = "GAMMA Weapons (Melee)"

ITEM.model = "models/cotz/gamma/world/w_knife4.mdl"

ITEM.price = 4250
ITEM.width = 2
ITEM.height = 1
ITEM.weight = 0.45

ITEM.class = "cw_cotz_gamma_knife4"
ITEM.weaponCategory = "knife"
ITEM.noBusiness = true
ITEM.canAttach = false
ITEM.canRepair = false

ITEM.knifetier = 3
ITEM.isPoachKnife = true

ITEM.exRender = true
ITEM.iconCam = {
	pos = Vector(-2.15624, -203.41733, -0.30152),
	ang = Angle(0, 90, 0),
	fov = 3.461,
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
						["Model"] = "models/cotz/gamma/world/w_knife4.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(11.321, -1.098, -4.597),
						["UniqueID"] = "1022444410",
						["Bone"] = "right thigh",
						["Name"] = "knife4",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4983343876",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_knife4@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4137556326",
	},
},
}
