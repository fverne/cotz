ITEM.name = "TT-33 (Modern)"
ITEM.description = "TT-33 (Modern), chambered for 7.62x25mm."
ITEM.longdesc = "A Soviet, semi-automatic pistol developed as a service pistol for the Soviet military to replace the Nagant M1895 revolver. During its lifetime, many communist or Soviet bloc countries made variations of the TT-33 pistol until it was eventually replaced by the Makarov PM in 1952."
ITEM.category = "GAMMA Weapons (7.62x25mm)"

ITEM.model = "models/cotz/gamma/world/tt33_modern.mdl"

ITEM.price = 800
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 0.854
ITEM.bulletweight = 0.010625

ITEM.class = "cw_cotz_gamma_tt33_modern"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(1.99559, -204.49171, 0.57934),
	ang = Angle(0, 90, 0),
	fov = 2.735,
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
						["Angles"] = Angle(-16.447, -95.444, -31.473),
						["Model"] = "models/cotz/gamma/world/tt33_modern.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-8.105, 5.417, 2.093),
						["UniqueID"] = "3550879127",
						["Bone"] = "pelvis",
						["Name"] = "tt33_modern",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2949314025",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_tt33_modern@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1576611723",
	},
},
}
