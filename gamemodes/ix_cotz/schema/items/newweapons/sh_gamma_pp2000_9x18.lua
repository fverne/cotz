ITEM.name = "PP-2000 (9x18mm)"
ITEM.description = "PP-2000 converted to fire 9x18mm ammunition."
ITEM.longdesc = "The conversion takes 9x18mm ammunition. Check the chambering before loading rounds intended for a standard PP-2000."
ITEM.category = "GAMMA Weapons (9x18mm)"

ITEM.model = "models/cotz/gamma/world/w_pp2000.mdl"

ITEM.price = 14000
ITEM.width = 3
ITEM.height = 1
ITEM.unloadedweight = 1.66
ITEM.bulletweight = 0.010666667

ITEM.class = "cw_cotz_gamma_pp2000_9x18"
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
						["Angles"] = Angle(4.247, -179.51, -179.139),
						["Model"] = "models/cotz/gamma/world/w_pp2000.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(1.827, -5.446, -4.058),
						["UniqueID"] = "1564716169",
						["Bone"] = "spine 2",
						["Name"] = "pp2000",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3544004937",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_pp2000_9x18@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2377629384",
	},
},
}
