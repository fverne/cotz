ITEM.name = "Glock 19"
ITEM.description = "Glock 19, chambered for 9x19MM."
ITEM.longdesc = "Reliability, durability and simplicity have made the Glock 19 one of the most widely used sidearms in law enforcement. Due to its reduced dimensions when compared to the Glock 17, it is ideal for use as a backup weapon or for concealed carry purposes. The \"Hornet\" is equipped with a 40-round extended magazine and fully automatic fire for an unprecedented amount of firepower in a small package."
ITEM.category = "ZONA Weapons (9x19mm)"

ITEM.model = "models/cotz/zona/glock_custom/w_glock_custom.mdl"

ITEM.price = 1200
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 0.595
ITEM.bulletweight = 0.012

ITEM.class = "cw_cotz_zona_glock_custom"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(0.52783, -204.83622, -0.93181),
	ang = Angle(0, 90, 0),
	fov = 5.290,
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
						["Model"] = "models/cotz/zona/glock_custom/w_glock_custom.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-6.498, 4.333, 3.649),
						["UniqueID"] = "2833521111",
						["Bone"] = "pelvis",
						["Name"] = "glock_custom",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3171746217",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_glock_custom@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4608967627",
	},
},
}
