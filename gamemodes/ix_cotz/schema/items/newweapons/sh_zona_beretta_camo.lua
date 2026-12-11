ITEM.name = "Beretta Px4 Storm"
ITEM.description = "Beretta Px4 Storm, chambered for 9x19MM."
ITEM.longdesc = "The Beretta is perhaps best known as the standard pistol of the US Military that replaced the legendary M1911. Known for being accurate, durable and reliable, it's been adopted by several countries and has been setting the standards for military, police and tactical pistols for over a quarter century."
ITEM.category = "ZONA Weapons (9x19mm)"

ITEM.model = "models/cotz/zona/beretta_camo/w_beretta_camo.mdl"

ITEM.price = 3000
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 0.785
ITEM.bulletweight = 0.012

ITEM.class = "cw_cotz_zona_beretta_camo"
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
				["Arguments"] = "cw_cotz_zona_beretta_camo@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2729990982",
	},
},
}
