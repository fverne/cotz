ITEM.name = "MP-443 Grach (9x18mm)"
ITEM.description = "MP-443 Grach converted to fire 9x18mm ammunition."
ITEM.longdesc = "The conversion takes 9x18mm ammunition. Check the chambering before loading rounds intended for a standard MP-443 Grach."
ITEM.category = "GAMMA Weapons (9x18mm)"

ITEM.model = "models/cotz/zona/mp443/w_mp443.mdl"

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
	pos = Vector(2.30266, -204.94248, -0.66392),
	ang = Angle(0, 90, 0),
	fov = 3.196,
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
						["Angles"] = Angle(-21.647, -95.327, -30.627),
						["Model"] = "models/cotz/zona/mp443/w_mp443.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-6.399, 5.875, 2.73),
						["UniqueID"] = "2786889991",
						["Bone"] = "pelvis",
						["Name"] = "mp443",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3260385657",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_mp443_9x18@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4503616283",
	},
},
}
