ITEM.name = "TOZ-66 (Single Shot)"
ITEM.description = "TOZ-66, chambered for 12 Gauge."
ITEM.longdesc = "A double barrel hunting shotgun, a classic Russian design popular with hunters and loners alike.\nThe cheap price and long barrel makes it useful for engaging animals and unarmed targets at ranges up to fifty meters.\nThe side-by-side barrels makes the weapon simpler built compared to the TOZ, but the sights are not aligned to both barrels."
ITEM.category = "GAMMA Weapons (12 Gauge)"

ITEM.model = "models/cotz/gamma/world/w_bm16_full.mdl"

ITEM.price = 7900
ITEM.width = 5
ITEM.height = 1
ITEM.unloadedweight = 3.4
ITEM.bulletweight = 0.045

ITEM.class = "cw_cotz_gamma_bm16_full"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(9.73836, -171.67226, -0.96832),
	ang = Angle(0, 90, 0),
	fov = 14.957,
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
						["Angles"] = Angle(6.329, -179.248, -178.796),
						["Model"] = "models/cotz/gamma/world/w_bm16_full.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(14.63, -5.436, -4.739),
						["UniqueID"] = "3250495396",
						["Bone"] = "spine 2",
						["Name"] = "bm16_full",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2780002266",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_bm16_full@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2014424504",
	},
},
}
