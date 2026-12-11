ITEM.name = "MP-443 Grach (9x18mm)"
ITEM.description = "MP-443 Grach converted to fire 9x18mm ammunition."
ITEM.longdesc = "The conversion takes 9x18mm ammunition. Check the chambering before loading rounds intended for a standard MP-443 Grach."
ITEM.category = "GAMMA Weapons (9x18mm)"

ITEM.model = "models/cotz/gamma/world/w_mp443.mdl"

ITEM.price = 3400
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 0.95
ITEM.bulletweight = 0.010666667

ITEM.class = "cw_cotz_gamma_mp443_9x18"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(2.45975, -253.64068, 0.83478),
	ang = Angle(0, 90, 0),
	fov = 2.311,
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
						["Angles"] = Angle(-16.447, -95.444, -31.473),
						["Model"] = "models/cotz/gamma/world/w_mp443.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-8.446, 5.879, 1.899),
						["UniqueID"] = "3166252514",
						["Bone"] = "pelvis",
						["Name"] = "mp443",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3383338755",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_mp443_9x18@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2193537372",
	},
},
}
