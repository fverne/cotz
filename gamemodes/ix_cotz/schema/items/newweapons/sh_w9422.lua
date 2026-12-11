ITEM.name = "Winchester Model 1873 (7.62x25mm)"
ITEM.description = "Winchester Model 1873 converted to fire 7.62x25mm ammunition."
ITEM.longdesc = "The conversion takes 7.62x25mm ammunition. Check the chambering before loading rounds intended for a standard Winchester Model 1873."
ITEM.category = "GAMMA Weapons (7.62x25mm)"

ITEM.model = "models/cotz/gamma/world/w_winchester1873.mdl"

ITEM.price = 5000
ITEM.width = 6
ITEM.height = 1
ITEM.unloadedweight = 4.3
ITEM.bulletweight = 0.010625

ITEM.class = "cw_cotz_gamma_winchester1873_762x25"
ITEM.weaponCategory = "primary"
ITEM.previousAmmo = ".22LR"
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
						["UniqueID"] = "2086711672",
						["Bone"] = "spine 2",
						["Name"] = "winchester1873",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "191332846",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_winchester1873_762x25@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2456735828",
	},
},
}
