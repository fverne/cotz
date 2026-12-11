ITEM.name = "PP-2000 (3-round burst)"
ITEM.description = "PP-2000, chambered for 9x19mm."
ITEM.longdesc = "The PP-2000 is a conventional blowback-operated weapon.\nThe PP-2000 is designed as a close-quarter combat weapon, intended for riot police and special operations forces.\nIn 2008, it was adopted as a standard SMG in the Russian police.\nIts high rate of fire makes it perfect for defending yourself against smaller mutants and bandits."
ITEM.category = "GAMMA Weapons (9x19mm)"

ITEM.model = "models/cotz/gamma/world/w_pp2000.mdl"

ITEM.price = 14000
ITEM.width = 3
ITEM.height = 1
ITEM.unloadedweight = 1.66
ITEM.bulletweight = 0.012

ITEM.class = "cw_cotz_gamma_pp2000"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(-2.97298, -203.79993, 0.54614),
	ang = Angle(0, 90, 0),
	fov = 7.672,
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
						["Model"] = "models/cotz/gamma/world/w_pp2000.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(1.828, -5.428, -4.639),
						["UniqueID"] = "1694764471",
						["Bone"] = "spine 2",
						["Name"] = "pp2000",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4310500809",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_pp2000@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3470213035",
	},
},
}
