ITEM.name = "Glock 17 White Viper"
ITEM.description = "Glock 17 White Viper, chambered for 9x19MM."
ITEM.longdesc = "Glock 17 is an Austrian pistol designed by Glock company for the Austrian army purposes. Thanks to both to its impressive combat characteristics and reliablity gained wide recognition and popularity also as a police, shooting sports and civilian self-defence weapon. This variant changes the bolt and reciever to the Viper Development build, including a compensator to control better recoil. Also comes semi full auto by default. Can not hold a silencer. Has bit more RPM, barely higher change to misfire."
ITEM.category = "ZONA Weapons (9x19mm)"

ITEM.model = "models/cotz/zona/eft_glock_viper/w_eft_glock_viper.mdl"

ITEM.price = 7400
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 0.85
ITEM.bulletweight = 0.012

ITEM.class = "cw_cotz_zona_eft_glock_viper"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(8.63566, -205.25455, -0.84983),
	ang = Angle(0, 90, 0),
	fov = 2.644,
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
						["Model"] = "models/cotz/zona/eft_glock_viper/w_eft_glock_viper.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-5.491, 11.703, 0.394),
						["UniqueID"] = "3343140489",
						["Bone"] = "pelvis",
						["Name"] = "eft_glock_viper",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2737622775",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_eft_glock_viper@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1838617749",
	},
},
}
