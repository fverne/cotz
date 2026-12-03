ITEM.name = "TOZ-194"
ITEM.description = "TOZ-194, chambered for 12 Gauge."
ITEM.longdesc = "A plain Russian pump-action with a pistol grip and a tube that runs almost to the muzzle."
ITEM.category = "GAMMA Weapons (12 Gauge)"

ITEM.model = "models/cotz/gamma/world/w_wincheaster1300.mdl"

ITEM.price = 8000
ITEM.width = 4
ITEM.height = 1
ITEM.unloadedweight = 2.9
ITEM.bulletweight = 0.045

ITEM.class = "cw_cotz_gamma_wincheaster1300"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(16.95077, -273.3268, 1.3572),
	ang = Angle(0, 90, 0),
	fov = 9.084,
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
						["Model"] = "models/cotz/gamma/world/w_wincheaster1300.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(21.542, -5.459, -1.63),
						["UniqueID"] = "3828061394",
						["Bone"] = "spine 2",
						["Name"] = "wincheaster1300",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2152103084",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_wincheaster1300@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1314965198",
	},
},
}
