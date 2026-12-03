ITEM.name = "Beretta 92F (Modern)"
ITEM.description = "Beretta 92F (Modern), chambered for 9x19mm."
ITEM.longdesc = "The Beretta is perhaps best known as the standard pistol of the US Military that replaced the legendary M1911. Known for being accurate, durable and reliable, it's been adopted by several countries and has been setting the standards for military, police and tactical pistols for over a quarter century."
ITEM.category = "GAMMA Weapons (9x19mm)"

ITEM.model = "models/cotz/gamma/world/w_beretta_modern.mdl"

ITEM.price = 3000
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 0.95
ITEM.bulletweight = 0.012

ITEM.class = "cw_cotz_gamma_beretta_modern"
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
						["Angles"] = Angle(-21.645, -95.326, -30.628),
						["Model"] = "models/cotz/gamma/world/w_beretta_modern.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-8.177, 6.246, 2.02),
						["UniqueID"] = "1623476242",
						["Bone"] = "pelvis",
						["Name"] = "beretta_modern",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4373401708",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_beretta_modern@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3675722254",
	},
},
}
