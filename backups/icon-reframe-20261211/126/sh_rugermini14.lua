ITEM.name = "ADAR 2-15"
ITEM.description = "A semi-automatic carbine chambered for 5.56x45mm."
ITEM.longdesc = "This ADAR keeps the controls and upper receiver of the AR-pattern carbine. A short magazine holds fifteen rounds."
ITEM.category = "GAMMA Weapons (5.56x45mm)"

ITEM.model = "models/cotz/zona/adar2_15/w_adar2_15.mdl"

ITEM.price = 12900
ITEM.width = 5
ITEM.height = 1
ITEM.unloadedweight = 2.880
ITEM.bulletweight = 0.011333333

ITEM.class = "cw_cotz_zona_adar2_15"
ITEM.weaponCategory = "primary"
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
