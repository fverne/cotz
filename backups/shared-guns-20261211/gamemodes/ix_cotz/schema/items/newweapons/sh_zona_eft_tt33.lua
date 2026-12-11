ITEM.name = "TT-33"
ITEM.description = "TT-33, chambered for 7.62x25MM."
ITEM.longdesc = "A legendary pistol that has seen numerous military conflicts throughout the years and is still in service in certain regions of the world, in one variation or another. This one is a classic TT-33, the most mass-produced version. It features a Browning short-recoil tilting-barrel system, but other than that, the construction design is very unique - it is purposefully simple, single-action, and no safety measures except half-cock notch, which makes it be able to withstand horrible operating abuse. Thanks to the powerful 7.62x25 cartridge and relatively long barrel, the TT boasts high muzzle velocity, penetration, and impressive accuracy, even over long distances."
ITEM.category = "ZONA Weapons (7.62x25mm)"

ITEM.model = "models/cotz/zona/eft_tt33/w_eft_tt33.mdl"

ITEM.price = 800
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 1.2
ITEM.bulletweight = 0.01063

ITEM.class = "cw_cotz_zona_eft_tt33"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(1.64782, -204.99299, -0.33971),
	ang = Angle(0, 90, 0),
	fov = 2.486,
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
						["Model"] = "models/cotz/zona/eft_tt33/w_eft_tt33.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-6.587, 5.168, 2.688),
						["UniqueID"] = "5237660887",
						["Bone"] = "pelvis",
						["Name"] = "eft_tt33",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1279898793",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_eft_tt33@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2187030219",
	},
},
}
