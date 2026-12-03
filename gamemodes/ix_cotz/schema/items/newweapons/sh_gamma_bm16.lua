ITEM.name = "TOZ-66 (Sawn-off)"
ITEM.description = "TOZ-66 (Sawn-off), chambered for 12 Gauge."
ITEM.longdesc = "A break-action, double barrel shotgun intended for amateur hunting and general civilian use. The barrels and stock have been manually shortened to make the weapon lighter and more compact. Though quick to wield, its range and accuracy suffers but it is a devastating close range weapon, nonetheless."
ITEM.category = "GAMMA Weapons (12 Gauge)"

ITEM.model = "models/cotz/gamma/world/w_bm16.mdl"

ITEM.price = 4400
ITEM.width = 3
ITEM.height = 1
ITEM.unloadedweight = 1.92
ITEM.bulletweight = 0.045

ITEM.class = "cw_cotz_gamma_bm16"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(6.14462, -179.96168, 0.43081),
	ang = Angle(0, 90, 0),
	fov = 6.695,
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
						["Model"] = "models/cotz/gamma/world/w_bm16.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(10.904, -5.512, -3.744),
						["UniqueID"] = "5264373092",
						["Bone"] = "spine 2",
						["Name"] = "bm16",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1303452954",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_bm16@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2148722552",
	},
},
}
