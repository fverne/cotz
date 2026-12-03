ITEM.name = "Mangun's TT-33 (Modern)"
ITEM.description = "Mangun's TT-33 (Modern), chambered for 7.62x25mm."
ITEM.longdesc = "A Soviet, semi-automatic pistol developed as a service pistol for the Soviet military to replace the Nagant M1895 revolver. During its lifetime, many communist or Soviet bloc countries made variations of the TT-33 pistol until it was eventually replaced by the Makarov PM in 1952."
ITEM.category = "GAMMA Weapons (7.62x25mm)"

ITEM.model = "models/cotz/gamma/world/tt33_modern_tt_upgr_kit.mdl"

ITEM.price = 800
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 0.854
ITEM.bulletweight = 0.010625

ITEM.class = "cw_cotz_gamma_tt33_modern_tt_upgr_kit"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(1.94911, -186.74221, 0.43615),
	ang = Angle(0, 90, 0),
	fov = 2.995,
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
						["Model"] = "models/cotz/gamma/world/tt33_modern_tt_upgr_kit.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-7.958, 5.38, 2.179),
						["UniqueID"] = "1237986855",
						["Bone"] = "pelvis",
						["Name"] = "tt33_modern_tt_upgr_kit",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4792968793",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_tt33_modern_tt_upgr_kit@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4027915323",
	},
},
}
