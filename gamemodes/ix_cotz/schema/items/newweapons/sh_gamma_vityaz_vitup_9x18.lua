ITEM.name = "PP-19-01 Vityaz [Kit] (9x18mm)"
ITEM.description = "PP-19-01 Vityaz [Kit] converted to fire 9x18mm ammunition."
ITEM.longdesc = "The conversion takes 9x18mm ammunition. Check the chambering before loading rounds intended for a standard PP-19-01 Vityaz [Kit]."
ITEM.category = "GAMMA Weapons (9x18mm)"

ITEM.model = "models/cotz/gamma/world/w_vityaz_vitup.mdl"

ITEM.price = 17500
ITEM.width = 3
ITEM.height = 2
ITEM.unloadedweight = 2.88
ITEM.bulletweight = 0.010666667

ITEM.class = "cw_cotz_gamma_vityaz_vitup_9x18"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(2.98821, -258.30142, 0.69341),
	ang = Angle(0, 90, 0),
	fov = 6.657,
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
						["Model"] = "models/cotz/gamma/world/w_vityaz_vitup.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(7.761, -5.433, -3.469),
						["UniqueID"] = "2952743653",
						["Bone"] = "spine 2",
						["Name"] = "vityaz_vitup",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3373222810",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_vityaz_vitup_9x18@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "536230452",
	},
},
}
