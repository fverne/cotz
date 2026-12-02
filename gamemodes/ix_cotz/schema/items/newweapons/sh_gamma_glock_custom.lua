ITEM.name = "HS2000"
ITEM.description = "HS2000, chambered for 9x19mm."
ITEM.longdesc = "Reliability, durability and simplicity have made the Glock 19 one of the most widely used sidearms in law enforcement. Due to its reduced dimensions when compared to the Glock 17, it is ideal for use as a backup weapon or for concealed carry purposes. The \"Hornet\" is equipped with a 40-round extended magazine and fully automatic fire for an unprecedented amount of firepower in a small package."
ITEM.category = "GAMMA Weapons (Extra Ports)"

ITEM.model = "models/cotz/gamma/world/glock_custom.mdl"

ITEM.price = 1200
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 1.01
ITEM.bulletweight = 0.008

ITEM.class = "cw_cotz_gamma_glock_custom"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(6.31713, -272.51919, 0.09927),
	ang = Angle(0, 90, 0),
	fov = 3.963,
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
						["Model"] = "models/cotz/gamma/world/glock_custom.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-7.581, 9.67, 1.34),
						["UniqueID"] = "4936084127",
						["Bone"] = "pelvis",
						["Name"] = "glock_custom",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1111188193",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_glock_custom@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2355732611",
	},
},
}
