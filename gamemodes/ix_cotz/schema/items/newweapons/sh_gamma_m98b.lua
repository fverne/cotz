ITEM.name = "Barrett M98B"
ITEM.description = "Barrett M98B, chambered for .300 Win Mag."
ITEM.longdesc = "Barrett wanted to create a tactical firearm chambered for .338 Lapua Magnum but rather than modifying a hunting rifle, they created an original design for the M98B. Sporting a simple design, it is easy for users to disassemble and clean, and thanks to its durability, versatility, and accuracy, is popular among those who demand optimum performance with unmatched reliability."
ITEM.category = "GAMMA Weapons (.300 Win Mag)"

ITEM.model = "models/cotz/gamma/world/w_m98b.mdl"

ITEM.price = 98000
ITEM.width = 6
ITEM.height = 2
ITEM.unloadedweight = 7.5
ITEM.bulletweight = 0.044

ITEM.class = "cw_cotz_gamma_m98b"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(12.06016, -204.98906, 3.09662),
	ang = Angle(0, 90, 0),
	fov = 14.216,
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
						["Model"] = "models/cotz/gamma/world/w_m98b.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(16.479, -4.482, -0.462),
						["UniqueID"] = "4897407004",
						["Bone"] = "spine 2",
						["Name"] = "m98b",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1074894946",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_m98b@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2377337344",
	},
},
}
