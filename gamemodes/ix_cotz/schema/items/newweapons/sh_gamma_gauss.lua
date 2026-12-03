ITEM.name = "Gauss Rifle"
ITEM.description = "Gauss Rifle, chambered for Gauss Battery."
ITEM.longdesc = "A highly experimental, extremely accurate, artefact-powered weapon made by an unknown party in the Zone. Instead of gunpowder, the gauss rifle utilizes electromagnetic forces to launch projectiles at incredible speeds similar to a railgun. Proportionate to its tremendous firepower, the recoil is surprisingly controllable. Among other weapons of its class, its accuracy and firepower is unmatched."
ITEM.category = "GAMMA Weapons (Gauss)"

ITEM.model = "models/cotz/gamma/world/gauss.mdl"

ITEM.price = 110000
ITEM.width = 7
ITEM.height = 2
ITEM.unloadedweight = 12.768
ITEM.bulletweight = 0.075

ITEM.class = "cw_cotz_gamma_gauss"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(6.16653, -204.21263, 2.24333),
	ang = Angle(0, 90, 0),
	fov = 9.097,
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
						["Model"] = "models/cotz/gamma/world/gauss.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(10.812, -4.931, -1.695),
						["UniqueID"] = "3389423457",
						["Bone"] = "spine 2",
						["Name"] = "gauss",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2649462559",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_gauss@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1876512125",
	},
},
}
