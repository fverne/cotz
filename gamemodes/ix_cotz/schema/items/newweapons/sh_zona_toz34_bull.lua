ITEM.name = "TOZ-34 \"Bull\""
ITEM.description = "TOZ-34 \"Bull\", chambered for 12 Gauge."
ITEM.longdesc = "Hand made modification of TOZ-34 that uses only specially made \"Bull\" ammunition that could probably stop a tank. Modifications are mostly related to the strength of the gun, and at a first glance, it looks simply like a decorated TOZ-34. But when you take a closer look, you can see that barrel is made from a unique metal, betraying its non-standard origin, and the stock is also made from some type of carbon fibre, inscribed with the letter \"F\". It's hard to tell who made it and how it ended up in the Zone..."
ITEM.category = "ZONA Weapons (12 Gauge)"

ITEM.model = "models/cotz/zona/toz34_bull/w_toz34_bull.mdl"

ITEM.price = 23500
ITEM.width = 6
ITEM.height = 1
ITEM.unloadedweight = 3.9
ITEM.bulletweight = 0.06

ITEM.class = "cw_cotz_zona_toz34_bull"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(11.21247, -204.86463, -0.92313),
	ang = Angle(0, 90, 0),
	fov = 15.583,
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
						["Model"] = "models/cotz/zona/toz34_bull/w_toz34_bull.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(16.076, -4.209, -4.558),
						["UniqueID"] = "3697153773",
						["Bone"] = "spine 2",
						["Name"] = "toz34_bull",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2291334803",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_toz34_bull@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1446069489",
	},
},
}
