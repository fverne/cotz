ITEM.name = "HK21E"
ITEM.description = "HK21E, chambered for 7.62x51mm."
ITEM.longdesc = "A belt-fed heavy machine gun built on the long roller-delayed HK receiver."
ITEM.category = "GAMMA Weapons (7.62x51mm)"

ITEM.model = "models/cotz/gamma/world/hk21.mdl"

ITEM.price = 55000
ITEM.width = 6
ITEM.height = 2
ITEM.unloadedweight = 7.68
ITEM.bulletweight = 0.025333333

ITEM.class = "cw_cotz_gamma_hk21"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(6.83339, -226.25673, 2.19645),
	ang = Angle(0, 90, 0),
	fov = 11.314,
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
						["Model"] = "models/cotz/gamma/world/hk21.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(11.486, -5.721, -1.681),
						["UniqueID"] = "4510500170",
						["Bone"] = "spine 2",
						["Name"] = "hk21",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2023836980",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_hk21@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2802030422",
	},
},
}
