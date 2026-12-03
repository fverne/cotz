ITEM.name = "Ingram MAC-18"
ITEM.description = "Ingram MAC-18, chambered for .45 ACP."
ITEM.longdesc = "A boxy stamped receiver with the magazine in the grip and a telescoping wire stock along its side."
ITEM.category = "GAMMA Weapons (.45 ACP)"

ITEM.model = "models/cotz/gamma/world/w_mac10.mdl"

ITEM.price = 6000
ITEM.width = 2
ITEM.height = 2
ITEM.unloadedweight = 1.59
ITEM.bulletweight = 0.020714286

ITEM.class = "cw_cotz_gamma_mac10"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(1.08854, -148.07825, 0.73489),
	ang = Angle(0, 90, 0),
	fov = 8.675,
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
						["Model"] = "models/cotz/gamma/world/w_mac10.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(5.838, -4.825, -4.015),
						["UniqueID"] = "3907012202",
						["Bone"] = "spine 2",
						["Name"] = "mac10",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2098777620",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_mac10@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1386943606",
	},
},
}
