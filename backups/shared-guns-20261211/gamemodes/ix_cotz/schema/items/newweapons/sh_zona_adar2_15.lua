ITEM.name = "ADAR 2-15"
ITEM.description = "ADAR 2-15, chambered for 5.56x45MM."
ITEM.longdesc = "The ADAR 2-15 Russian civilian carbine that is based on the design of the AR-15. The carbine is produced in St. Petersburg with use of Israeli components and chrome barrels made by Molot Arms."
ITEM.category = "ZONA Weapons (5.56x45mm)"

ITEM.model = "models/cotz/zona/adar2_15/w_adar2_15.mdl"

ITEM.price = 24900
ITEM.width = 5
ITEM.height = 1
ITEM.unloadedweight = 2.88
ITEM.bulletweight = 0.01133

ITEM.class = "cw_cotz_zona_adar2_15"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(11.98545, -206.73117, -2.44767),
	ang = Angle(0, 90, 0),
	fov = 10.330,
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
						["Model"] = "models/cotz/zona/adar2_15/w_adar2_15.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(16.993, -2.363, -6.027),
						["UniqueID"] = "4995314533",
						["Bone"] = "spine 2",
						["Name"] = "adar2_15",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1035180827",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_adar2_15@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2417060217",
	},
},
}
