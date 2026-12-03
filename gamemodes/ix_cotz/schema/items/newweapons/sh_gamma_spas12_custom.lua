ITEM.name = "SPAS-12 [custom]"
ITEM.description = "SPAS-12 [custom], chambered for 12 Gauge."
ITEM.longdesc = "The SPAS-12 can be switched between pump and gas operation with a button on its forend."
ITEM.category = "GAMMA Weapons (12 Gauge)"

ITEM.model = "models/cotz/gamma/world/spas12_custom.mdl"

ITEM.price = 14000
ITEM.width = 5
ITEM.height = 1
ITEM.unloadedweight = 4.13
ITEM.bulletweight = 0.045

ITEM.class = "cw_cotz_gamma_spas12_custom"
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
						["Model"] = "models/cotz/gamma/world/spas12_custom.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(17.361, -5.126, -2.233),
						["UniqueID"] = "4211049060",
						["Bone"] = "spine 2",
						["Name"] = "spas12_custom",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2398784026",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_spas12_custom@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1087133816",
	},
},
}
