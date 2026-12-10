ITEM.name = "Glock 17 Red Viper"
ITEM.description = "Glock 17 Red Viper, chambered for 9x19MM."
ITEM.longdesc = "Glock 17 is an Austrian pistol designed by Glock company for the Austrian army purposes. Thanks to both to its impressive combat characteristics and reliablity gained wide recognition and popularity also as a police, shooting sports and civilian self-defence weapon. This variant changes the bolt and reciever to the Alpha Wolf Development build, including a compensator to control better recoil. Also comes semi full auto by default. Can not hold a silencer. Has higher RPM but in exchange for more error to fire."
ITEM.category = "ZONA Weapons (9x19mm)"

ITEM.model = "models/cotz/zona/eft_glock_alpha/w_eft_glock_alpha.mdl"

ITEM.price = 7400
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 0.755
ITEM.bulletweight = 0.012

ITEM.class = "cw_cotz_zona_eft_glock_alpha"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(8.48716, -205.26841, -1.18322),
	ang = Angle(0, 90, 0),
	fov = 2.722,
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
						["Model"] = "models/cotz/zona/eft_glock_alpha/w_eft_glock_alpha.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-5.313, 11.651, 0.709),
						["UniqueID"] = "1662631687",
						["Bone"] = "pelvis",
						["Name"] = "eft_glock_alpha",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4410333049",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_eft_glock_alpha@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3636890907",
	},
},
}
