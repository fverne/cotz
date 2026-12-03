ITEM.name = "Beretta Px4 Storm"
ITEM.description = "Beretta Px4 Storm, chambered for 9x19mm."
ITEM.longdesc = "The Beretta is perhaps best known as the standard pistol of the US Military that replaced the legendary M1911. Known for being accurate, durable and reliable, it's been adopted by several countries and has been setting the standards for military, police and tactical pistols for over a quarter century."
ITEM.category = "GAMMA Weapons (9x19mm)"

ITEM.model = "models/cotz/gamma/world/w_beretta_camo.mdl"

ITEM.price = 3000
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 0.95
ITEM.bulletweight = 0.012

ITEM.class = "cw_cotz_gamma_beretta_camo"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(2.35691, -308.62988, 0.68836),
	ang = Angle(0, 90, 0),
	fov = 2.146,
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
						["Angles"] = Angle(-21.645, -95.326, -30.628),
						["Model"] = "models/cotz/gamma/world/w_beretta_camo.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-8.375, 5.96, 2.337),
						["UniqueID"] = "2520044050",
						["Bone"] = "pelvis",
						["Name"] = "beretta_camo",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4064033388",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_beretta_camo@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4771678222",
	},
},
}
