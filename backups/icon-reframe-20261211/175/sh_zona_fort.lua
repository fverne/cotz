ITEM.name = "Fort-12"
ITEM.description = "Fort-12, chambered for 9x18MM."
ITEM.longdesc = "The Fort-12 is an attempt for recently-independent Ukraine (from August 1991) to create its own police pistol to replace the Soviet-era Makarov PM, while still using the same 9x18 caliber. Designed in 1995 and developed in 1998 by Ukrainian firearms designer RPC Fort, this is a formidable pistol considered to be an upgrade of the PM itself. Although it may have reliability issues, especially due to the lack of the safe decocking facility, it compensates for the accuracy, magazine and ergonomics. This model comes with a threaded barrel, allowing it to equip silencers by default."
ITEM.category = "ZONA Weapons (9x18mm)"

ITEM.model = "models/cotz/zona/fort/w_fort.mdl"

ITEM.price = 300
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 0.83
ITEM.bulletweight = 0.01

ITEM.class = "cw_cotz_zona_fort"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(2.14231, -204.51198, -0.32778),
	ang = Angle(0, 90, 0),
	fov = 3.423,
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
						["Model"] = "models/cotz/zona/fort/w_fort.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-6.955, 5.751, 2.724),
						["UniqueID"] = "3387683929",
						["Bone"] = "pelvis",
						["Name"] = "fort",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2651135015",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_fort@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1872684613",
	},
},
}
