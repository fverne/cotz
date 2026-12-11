ITEM.name = "BENELLI M1014 SHOTGUN"
ITEM.description = "BENELLI M1014 SHOTGUN, chambered for 12 Gauge."
ITEM.longdesc = "Two gas pistons cycle the M1014's bolt. A collapsible stock shortens the shotgun for carry, and the rear ghost ring gives a clear view of the front post."
ITEM.category = "ZONA Weapons (12 Gauge)"

ITEM.model = "models/cotz/zona/benelli_m1014/w_benelli_m1014.mdl"

ITEM.price = 11500
ITEM.width = 6
ITEM.height = 1
ITEM.unloadedweight = 4.13
ITEM.bulletweight = 0.045

ITEM.class = "cw_cotz_zona_benelli_m1014"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(4.00788, -205.30075, -0.59678),
	ang = Angle(0, 90, 0),
	fov = 11.549,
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
						["Model"] = "models/cotz/zona/benelli_m1014/w_benelli_m1014.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(8.876, -3.86, -5.037),
						["UniqueID"] = "2769270711",
						["Bone"] = "spine 2",
						["Name"] = "benelli_m1014",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3236585417",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_benelli_m1014@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4542211499",
	},
},
}
