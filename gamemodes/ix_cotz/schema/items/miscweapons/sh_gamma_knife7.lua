ITEM.name = "Monolith Blade"
ITEM.description = "Monolith Blade, a melee weapon."
ITEM.longdesc = "A long single-edged blade, heavier than a utility knife and balanced for slashing."
ITEM.category = "GAMMA Weapons (Melee)"

ITEM.model = "models/cotz/gamma/world/w_knife7.mdl"

ITEM.price = 111550
ITEM.width = 2
ITEM.height = 1
ITEM.weight = 1.9

ITEM.class = "cw_cotz_gamma_knife7"
ITEM.weaponCategory = "knife"
ITEM.noBusiness = true
ITEM.canAttach = false
ITEM.canRepair = false

ITEM.knifetier = 4
ITEM.isPoachKnife = true

ITEM.exRender = true
ITEM.iconCam = {
	pos = Vector(-4.43293, -203.62032, -0.50236),
	ang = Angle(0, 90, 0),
	fov = 4.952,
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
						["Model"] = "models/cotz/gamma/world/w_knife7.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(13.462, -0.277, -4.691),
						["UniqueID"] = "1817783783",
						["Bone"] = "right thigh",
						["Name"] = "knife7",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4699710873",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_knife7@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3330678779",
	},
},
}
