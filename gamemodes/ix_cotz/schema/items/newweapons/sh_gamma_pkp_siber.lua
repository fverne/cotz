ITEM.name = "PKP Pecheneg (SIBER)"
ITEM.description = "PKP Pecheneg (SIBER), chambered for 7.62x54mmR."
ITEM.longdesc = "A modernized PKM machine gun chambered for the 7.62x54mm round, said to be more accurate than all its predecessors due to a heavier, non-removable forced air cooling barrel with radial cooling ribs and a unique handle which eliminates the haze effect from hot gases. Currently in use by Russian Army Spetsnaz and, though it was developed mainly for infantry use, is often fitted to light vehicles."
ITEM.category = "GAMMA Weapons (7.62x54mmR)"

ITEM.model = "models/cotz/gamma/world/pkp_siber.mdl"

ITEM.price = 61500
ITEM.width = 6
ITEM.height = 2
ITEM.unloadedweight = 8.7
ITEM.bulletweight = 0.018

ITEM.class = "cw_cotz_gamma_pkp_siber"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(9.00459, -235.94173, 0.799),
	ang = Angle(0, 90, 0),
	fov = 12.414,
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
						["Angles"] = Angle(4.247, -179.51, -179.139),
						["Model"] = "models/cotz/gamma/world/pkp_siber.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(13.749, -4.932, -2.925),
						["UniqueID"] = "4664198630",
						["Bone"] = "spine 2",
						["Name"] = "pkp_siber",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1912016280",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_pkp_siber@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2613893114",
	},
},
}
