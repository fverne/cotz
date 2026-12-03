ITEM.name = "KRISS Vector (9x19mm)"
ITEM.description = "KRISS Vector converted to fire 9x19mm ammunition."
ITEM.longdesc = "The conversion takes 9x19mm ammunition. Check the chambering before loading rounds intended for a standard KRISS Vector."
ITEM.category = "GAMMA Weapons (9x19mm)"

ITEM.model = "models/cotz/gamma/world/w_kriss_vector.mdl"

ITEM.price = 14700
ITEM.width = 3
ITEM.height = 2
ITEM.unloadedweight = 2.89
ITEM.bulletweight = 0.012

ITEM.class = "cw_cotz_gamma_kriss_vector_9x19"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(1.46564, -203.73381, -1.33662),
	ang = Angle(0, 90, 0),
	fov = 7.742,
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
						["Model"] = "models/cotz/gamma/world/w_kriss_vector.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(6.393, -5.502, -5.606),
						["UniqueID"] = "3852784483",
						["Bone"] = "spine 2",
						["Name"] = "kriss_vector",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "52674528",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_kriss_vector_9x19@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4014192846",
	},
},
}
