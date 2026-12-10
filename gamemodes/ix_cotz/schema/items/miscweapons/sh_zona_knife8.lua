ITEM.name = "United Cutlery M48 Kukri"
ITEM.description = "United Cutlery M48 Kukri, a melee weapon."
ITEM.longdesc = "The kukri's forward-curved blade puts its weight near the tip, so each cut chops like a small axe."
ITEM.category = "ZONA Weapons (Melee)"

ITEM.model = "models/cotz/zona/knife8/w_knife8.mdl"

ITEM.price = 111550
ITEM.width = 2
ITEM.height = 1
ITEM.weight = 1.9

ITEM.class = "cw_cotz_zona_knife8"
ITEM.weaponCategory = "knife"
ITEM.noBusiness = true
ITEM.canAttach = false
ITEM.canRepair = false

ITEM.knifetier = 4
ITEM.isPoachKnife = true

ITEM.iconCam = {
	pos = Vector(-14.70015, -205.17717, 4.24867),
	ang = Angle(0, 90, 0),
	fov = 4.868,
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
						["Angles"] = Angle(6.661, 15.27, -7.916),
						["Model"] = "models/cotz/zona/knife8/w_knife8.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(22.516, 3.115, -10.769),
						["UniqueID"] = "1093982406",
						["Bone"] = "right thigh",
						["Name"] = "knife8",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4919673016",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_knife8@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4218028762",
	},
},
}
