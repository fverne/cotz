ITEM.name = "Remington 700 McMillan"
ITEM.description = "Remington 700 McMillan, chambered for .338 Lapua."
ITEM.longdesc = "Model 700 rifles have been produced in the USA by Remington since 1962. It is possibly the most widely used bolt-action sniper and hunting rifle in the United States. It is the top product of Remington Arms. There are many variants of the rifle for different cartridges, however, the .338 Lapua Magnum cartridge was chosen for ammunition for this model for firing at long and extra-long distances. The rifle is fitted with a McMillan A5 stock, 26\" PGW Defense C14 fluted barrel and muzzle brake compensator, as well as a Badger Ordanance Embedded Front Rail for additional night sights."
ITEM.category = "ZONA Weapons (.338 Lapua)"

ITEM.model = "models/cotz/zona/rem700_mcmillan/w_rem700_mcmillan.mdl"

ITEM.price = 65000
ITEM.width = 6
ITEM.height = 1
ITEM.unloadedweight = 7.6
ITEM.bulletweight = 0.044

ITEM.class = "cw_cotz_zona_rem700_mcmillan"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(11.70129, -205.43093, 3.44231),
	ang = Angle(0, 90, 0),
	fov = 18.501,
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
						["Model"] = "models/cotz/zona/rem700_mcmillan/w_rem700_mcmillan.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(16.074, -3.551, -0.178),
						["UniqueID"] = "1783074265",
						["Bone"] = "spine 2",
						["Name"] = "rem700_mcmillan",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4264723879",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_rem700_mcmillan@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3499409349",
	},
},
}
