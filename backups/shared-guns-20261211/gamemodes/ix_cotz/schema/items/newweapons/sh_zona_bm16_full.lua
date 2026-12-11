ITEM.name = "TOZ-66"
ITEM.description = "TOZ-66, chambered for 12 Gauge."
ITEM.longdesc = "A double barrel hunting shotgun, a classic Russian design popular with hunters and loners alike.\nThe cheap price and long barrel makes it useful for engaging animals and unarmed targets at ranges up to fifty meters.\nThe side-by-side barrels makes the weapon simpler built compared to the TOZ, but the sights are not aligned to both barrels."
ITEM.category = "ZONA Weapons (12 Gauge)"

ITEM.model = "models/cotz/zona/bm16_full/w_bm16_full.mdl"

ITEM.price = 7900
ITEM.width = 5
ITEM.height = 1
ITEM.unloadedweight = 3.4
ITEM.bulletweight = 0.045

ITEM.class = "cw_cotz_zona_bm16_full"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(7.75971, -205.24905, -0.9345),
	ang = Angle(0, 90, 0),
	fov = 12.644,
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
						["Angles"] = Angle(6.327, -179.251, -178.795),
						["Model"] = "models/cotz/zona/bm16_full/w_bm16_full.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(12.642, -3.869, -4.958),
						["UniqueID"] = "3734117872",
						["Bone"] = "spine 2",
						["Name"] = "bm16_full",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2322003342",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_bm16_full@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1413296108",
	},
},
}
