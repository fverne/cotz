ITEM.name = "Beretta 92F (Modern) (Full Auto)"
ITEM.description = "Beretta 92F (Modern) fitted with a full-auto selector."
ITEM.longdesc = "The modified Beretta 92F (Modern) can fire a continuous string while the trigger is held. The selector retains the single-shot setting."
ITEM.category = "GAMMA Weapons (9x19mm)"

ITEM.model = "models/cotz/gamma/world/w_beretta_modern.mdl"

ITEM.price = 3000
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 1.08
ITEM.bulletweight = 0.012

ITEM.class = "cw_cotz_gamma_beretta_modern_full_auto"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(2.7555, -263.15511, 0.7581),
	ang = Angle(0, 90, 0),
	fov = 2.389,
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
						["Model"] = "models/cotz/gamma/world/w_beretta_modern.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-8.366, 6.172, 1.871),
						["UniqueID"] = "77152578",
						["Bone"] = "pelvis",
						["Name"] = "beretta_modern",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1296223093",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_beretta_modern_full_auto@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "439506140",
	},
},
}
