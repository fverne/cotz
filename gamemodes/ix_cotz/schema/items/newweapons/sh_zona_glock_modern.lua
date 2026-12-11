ITEM.name = "HS2000"
ITEM.description = "HS2000, chambered for 9x19MM."
ITEM.longdesc = "The HS2000 is a Croatian-made pistol, manufactured by HS Produkt. It has a polymer frame and fires based on a Striker, which is similar to the Glock pistols. Although despite being a HS2000, this is actually a HS-9 4.0 G2, which is a civilian version of the HS2000 itself out for the market. This is due to Black Market manufacturing, the internals are clearly HS2000 while the rest is simply marked as HS-9, it also comes with an ambidextrous setup. This pistol was being manufactured in 1995, until it got released in 1999. After 2001, the Police and Army of Croatia decided to adopt it, becoming their national gun. In USA, it is known as the \"Springfield XD\"."
ITEM.category = "ZONA Weapons (9x19mm)"

ITEM.model = "models/cotz/zona/glock_modern/w_glock_modern.mdl"

ITEM.price = 3600
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 0.7
ITEM.bulletweight = 0.012

ITEM.class = "cw_cotz_zona_glock_modern"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(-1.80784, -205.35515, -2.70486),
	ang = Angle(0, 90, 0),
	fov = 3.651,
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
						["Model"] = "models/cotz/zona/glock_modern/w_glock_modern.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-5.312, 2.509, 5.683),
						["UniqueID"] = "2623126594",
						["Bone"] = "pelvis",
						["Name"] = "glock_modern",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3357561916",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_glock_modern@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4672884318",
	},
},
}
