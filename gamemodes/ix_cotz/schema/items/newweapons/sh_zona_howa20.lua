ITEM.name = "Howa Type 20"
ITEM.description = "Howa Type 20, chambered for 5.56x45MM."
ITEM.longdesc = "A a gas operated, select-fire assault rifle appearing to be an amalgam of many modern weapons such as the FN SCAR-16, SIG 516 and HK 416, with hardly any original features to distinguish it. However, this is not necessarily a bad thing as typical requirements for a military weapon tend to include reliability, durability, ease of maintenance and combat effectiveness; all of which the Howa Type 20 effectively check."
ITEM.category = "ZONA Weapons (5.56x45mm)"

ITEM.model = "models/cotz/zona/howa20/w_howa20.mdl"

ITEM.price = 29000
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 4.3
ITEM.bulletweight = 0.01133

ITEM.class = "cw_cotz_zona_howa20"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(-7.98611, -206.0673, -1.83661),
	ang = Angle(0, 90, 0),
	fov = 10.106,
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
						["Model"] = "models/cotz/zona/howa20/w_howa20.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-2.915, -3.274, -7.606),
						["UniqueID"] = "3189454300",
						["Bone"] = "spine 2",
						["Name"] = "howa20",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2857754018",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_howa20@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1953507264",
	},
},
}
