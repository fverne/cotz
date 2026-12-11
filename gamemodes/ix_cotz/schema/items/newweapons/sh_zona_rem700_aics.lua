ITEM.name = "Remington 700 AICS"
ITEM.description = "Remington 700 AICS, chambered for .338 Lapua."
ITEM.longdesc = "Model 700 rifles have been produced in the USA by Remington since 1962. It is possibly the most widely used bolt-action sniper and hunting rifle in the United States. It is the top product of Remington Arms. There are many variants of the rifle for different cartridges, however, the .338 Lapua Magnum cartridge was chosen for ammunition for this model for firing at long and extra-long distances. The rifle is fitted with a AICS (Accuracy International Chassis Systems) stock, 22\" PGW Defense C14 fluted barrel and muzzle brake compensator, as well as a Badger Ordanance Embedded Front Rail for additional night sights."
ITEM.category = "ZONA Weapons (.338 Lapua)"

ITEM.model = "models/cotz/zona/rem700_aics/w_rem700_aics.mdl"

ITEM.price = 65000
ITEM.width = 6
ITEM.height = 1
ITEM.unloadedweight = 7
ITEM.bulletweight = 0.044

ITEM.class = "cw_cotz_zona_rem700_aics"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(16.66286, -205.33229, 2.03332),
	ang = Angle(0, 90, 0),
	fov = 15.831,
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
						["Model"] = "models/cotz/zona/rem700_aics/w_rem700_aics.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(21.161, -3.612, -1.029),
						["UniqueID"] = "4254929699",
						["Bone"] = "spine 2",
						["Name"] = "rem700_aics",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1775500125",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_rem700_aics@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3019000127",
	},
},
}
