ITEM.name = "Fort-21"
ITEM.description = "Fort-21, chambered for 9x19MM."
ITEM.longdesc = "The Fort-21.01 is a copy of the Jericho 941 manufactured by \"RPC Fort\", made after making a contract with \"Israel Military Industries\" in September 2009. Considering its relatively \"new\" status, especially in The Zone, it is a rather rare pistol, hence the price. It is modeled upon the CZ-75, in which case both can share their respective 16-rounds magazines. It uses 9x19 caliber instead of 9x18 unlike its older brothers, the Fort-12 and Fort-17. This model also seems to come with some aftermarket sights attachments with an intricate Green and Red Tritium dots design."
ITEM.category = "ZONA Weapons (9x19mm)"

ITEM.model = "models/cotz/zona/fort_snag/w_fort_snag.mdl"

ITEM.price = 3600
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 1.06
ITEM.bulletweight = 0.012

ITEM.class = "cw_cotz_zona_fort_snag"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(2.18801, -204.50391, -0.26184),
	ang = Angle(0, 90, 0),
	fov = 3.777,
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
						["Model"] = "models/cotz/zona/fort_snag/w_fort_snag.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-6.993, 5.778, 2.658),
						["UniqueID"] = "2676341535",
						["Bone"] = "pelvis",
						["Name"] = "fort_snag",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3412874081",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_fort_snag@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4653224195",
	},
},
}
