ITEM.name = "Beretta Px4 Storm (Full Auto)"
ITEM.description = "Beretta Px4 Storm fitted with a full-auto selector."
ITEM.longdesc = "The modified Beretta Px4 Storm can fire a continuous string while the trigger is held. The selector retains the single-shot setting."
ITEM.category = "GAMMA Weapons (9x19mm)"

ITEM.model = "models/cotz/zona/beretta_camo/w_beretta_camo.mdl"

ITEM.price = 3000
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 1.08
ITEM.bulletweight = 0.012

ITEM.class = "cw_cotz_gamma_beretta_camo_full_auto"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(1.02502, -204.64647, -0.46319),
	ang = Angle(0, 90, 0),
	fov = 3.262,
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
						["Model"] = "models/cotz/zona/beretta_camo/w_beretta_camo.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-6.865, 4.72, 3.18),
						["UniqueID"] = "4712526170",
						["Bone"] = "pelvis",
						["Name"] = "beretta_camo",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1829677348",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_beretta_camo_full_auto@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2729990982",
	},
},
}
