ITEM.name = "AK-101"
ITEM.description = "AK-101, chambered for 5.56x45MM."
ITEM.longdesc = "An assault rifle of the Kalashnikov series marketed at those looking for a weapon that combines the logistical compatibility and familiarity of the 5.56x45mm NATO round with the reliability of a Kalashnikov. The design of this rifle is similar to the AK-74 and is designed with modern and composite materials, including plastics that reduce weight and improve accuracy."
ITEM.category = "ZONA Weapons (5.56x45mm)"

ITEM.model = "models/cotz/zona/ak101/w_ak101.mdl"

ITEM.price = 17000
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 3.6
ITEM.bulletweight = 0.01133

ITEM.class = "cw_cotz_zona_ak101"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(-10.63916, -205.9779, -3.98522),
	ang = Angle(0, 90, 0),
	fov = 10.894,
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
						["Model"] = "models/cotz/zona/ak101/w_ak101.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-5.313, -3.44, -10.032),
						["UniqueID"] = "4868685635",
						["Bone"] = "spine 2",
						["Name"] = "ak101",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1179047741",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_ak101@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2556235103",
	},
},
}
