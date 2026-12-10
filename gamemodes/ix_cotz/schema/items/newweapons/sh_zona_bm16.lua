ITEM.name = "TOZ-66 (sawn-off)"
ITEM.description = "TOZ-66 (sawn-off), chambered for 12 Gauge."
ITEM.longdesc = "A break-action, double barrel shotgun intended for amateur hunting and general civilian use. The barrels and stock have been manually shortened to make the weapon lighter and more compact. Though quick to wield, its range and accuracy suffers but it is a devastating close range weapon, nonetheless."
ITEM.category = "ZONA Weapons (12 Gauge)"

ITEM.model = "models/cotz/zona/bm16/w_bm16.mdl"

ITEM.price = 4400
ITEM.width = 3
ITEM.height = 1
ITEM.unloadedweight = 1.92
ITEM.bulletweight = 0.045

ITEM.class = "cw_cotz_zona_bm16"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(4.96534, -205.18165, 0.46878),
	ang = Angle(0, 90, 0),
	fov = 5.924,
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
						["Model"] = "models/cotz/zona/bm16/w_bm16.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(9.711, -3.946, -3.87),
						["UniqueID"] = "4721004027",
						["Bone"] = "spine 2",
						["Name"] = "bm16",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1837909381",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_bm16@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2738487271",
	},
},
}
