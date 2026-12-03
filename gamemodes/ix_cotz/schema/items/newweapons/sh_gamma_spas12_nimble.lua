ITEM.name = "SPAS-12 [nimble]"
ITEM.description = "SPAS-12 [nimble], chambered for 12 Gauge."
ITEM.longdesc = "The modern fittings sit around the broad heat shield and heavy action of a SPAS-12."
ITEM.category = "GAMMA Weapons (12 Gauge)"

ITEM.model = "models/cotz/gamma/world/spas12_nimble.mdl"

ITEM.price = 15500
ITEM.width = 5
ITEM.height = 1
ITEM.unloadedweight = 4.13
ITEM.bulletweight = 0.045

ITEM.class = "cw_cotz_gamma_spas12_nimble"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(12.65635, -178.61212, 1.21847),
	ang = Angle(0, 90, 0),
	fov = 10.453,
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
						["Model"] = "models/cotz/gamma/world/spas12_nimble.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(17.361, -5.126, -2.233),
						["UniqueID"] = "4740937378",
						["Bone"] = "spine 2",
						["Name"] = "spas12_nimble",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1851530972",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_spas12_nimble@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2689197246",
	},
},
}
