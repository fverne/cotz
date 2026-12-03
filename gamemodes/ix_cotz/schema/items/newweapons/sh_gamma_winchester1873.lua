ITEM.name = "Winchester Model 1873"
ITEM.description = "Winchester Model 1873, chambered for .357 Magnum."
ITEM.longdesc = "The lever closes a toggle-link action whose tube magazine is loaded through a gate in the receiver."
ITEM.category = "GAMMA Weapons (.357 Magnum)"

ITEM.model = "models/cotz/gamma/world/w_winchester1873.mdl"

ITEM.price = 21000
ITEM.width = 6
ITEM.height = 1
ITEM.unloadedweight = 4.3
ITEM.bulletweight = 0.016153846

ITEM.class = "cw_cotz_gamma_winchester1873"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(8.17117, -218.87081, -0.38787),
	ang = Angle(0, 90, 0),
	fov = 12.854,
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
						["Model"] = "models/cotz/gamma/world/w_winchester1873.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(13.006, -5.229, -4.34),
						["UniqueID"] = "2745122002",
						["Bone"] = "spine 2",
						["Name"] = "winchester1873",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3218724012",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_winchester1873@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4528541390",
	},
},
}
