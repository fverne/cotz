ITEM.name = "Benelli M3 Super90 Kromo"
ITEM.description = "Benelli M3 Super90 Kromo, chambered for 12 Gauge."
ITEM.longdesc = "The Benelli M3 Kromo shotgun is very resistant and immune to corrosion. Its dynamic and original design, combined with surface treatment, makes it able to withstand the harshest climates as well as being suitable for marine use.\nIt features a 7 shell tubular magazine."
ITEM.category = "ZONA Weapons (12 Gauge)"

ITEM.model = "models/cotz/zona/m3super90kromo/w_m3super90kromo.mdl"

ITEM.price = 8000
ITEM.width = 4
ITEM.height = 1
ITEM.unloadedweight = 3.2
ITEM.bulletweight = 0.045

ITEM.class = "cw_cotz_zona_m3super90kromo"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(3.82995, -205.15405, -0.45913),
	ang = Angle(0, 90, 0),
	fov = 12.822,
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
						["Model"] = "models/cotz/zona/m3super90kromo/w_m3super90kromo.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(8.685, -4.006, -4.916),
						["UniqueID"] = "1804810318",
						["Bone"] = "spine 2",
						["Name"] = "m3super90kromo",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4284342320",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_m3super90kromo@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3511165522",
	},
},
}
