ITEM.name = "M4A1 VIPER"
ITEM.description = "M4A1 VIPER, chambered for 5.56x45MM."
ITEM.longdesc = "Coiled around a 10.3-inch barrel and clad in the signature Viper AR-15 handguard, this M4A1 build is engineered for operators who need maximum mobility without surrendering precision. The skeletonized handguard keeps weight low while offering full-length rail space for attachments, giving the platform a distinctly lean, venomous profile."
ITEM.category = "ZONA Weapons (5.56x45mm)"

ITEM.model = "models/cotz/zona/eft_m4_viper/w_eft_m4_viper.mdl"

ITEM.price = 17000
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 2.87
ITEM.bulletweight = 0.01133

ITEM.class = "cw_cotz_zona_eft_m4_viper"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(0.17967, -205.86459, -1.17754),
	ang = Angle(0, 90, 0),
	fov = 9.173,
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
						["Angles"] = Angle(6.327, -179.251, -178.795),
						["Model"] = "models/cotz/zona/eft_m4_viper/w_eft_m4_viper.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(5.129, -3.357, -6.047),
						["UniqueID"] = "3601542934",
						["Bone"] = "spine 2",
						["Name"] = "eft_m4_viper",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2999314280",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_eft_m4_viper@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1558191370",
	},
},
}
