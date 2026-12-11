ITEM.name = "TT-33 (GOLD)"
ITEM.description = "TT-33 (GOLD), chambered for 7.62x25MM."
ITEM.longdesc = "A legendary pistol that has seen numerous military conflicts throughout the years and is still in service in certain regions of the world, in one variation or another. This one is a classic TT-33, the most mass-produced version. It features a Browning short-recoil tilting-barrel system, but other than that, the construction design is very unique - it is purposefully simple, single-action, and no safety measures except half-cock notch, which makes it be able to withstand horrible operating abuse. Thanks to the powerful 7.62x25 cartridge and relatively long barrel, the TT boasts high muzzle velocity, penetration, and impressive accuracy, even over long distances."
ITEM.category = "ZONA Weapons (7.62x25mm)"

ITEM.model = "models/cotz/zona/eft_tt33_gold/w_eft_tt33_gold.mdl"

ITEM.price = 800
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 1.2
ITEM.bulletweight = 0.01063

ITEM.class = "cw_cotz_zona_eft_tt33_gold"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(1.85616, -204.99885, -0.23464),
	ang = Angle(0, 90, 0),
	fov = 2.385,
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
						["Angles"] = Angle(-21.647, -95.327, -30.627),
						["Model"] = "models/cotz/zona/eft_tt33_gold/w_eft_tt33_gold.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-6.621, 5.331, 2.524),
						["UniqueID"] = "3911274732",
						["Bone"] = "pelvis",
						["Name"] = "eft_tt33_gold",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2102970514",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_eft_tt33_gold@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1399749360",
	},
},
}
