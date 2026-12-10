ITEM.name = "Springfield Armory M1A 7.62x51 Rifle"
ITEM.description = "Springfield Armory M1A 7.62x51 Rifle, chambered for 7.62x51MM."
ITEM.longdesc = "M1A is a civilian version of the M14 rifle designed and manufactured by Springfield Armory, Inc. For the most part, it is identical to the M14. The most notable difference is the removal of the M14's fire selector switch, rendering the rifle permanently semi-automatic. The bayonet lug was also removed from the weapon."
ITEM.category = "ZONA Weapons (7.62x51mm)"

ITEM.model = "models/cotz/zona/m1a/w_m1a.mdl"

ITEM.price = 36000
ITEM.width = 6
ITEM.height = 2
ITEM.unloadedweight = 5.1
ITEM.bulletweight = 0.02533

ITEM.class = "cw_cotz_zona_m1a"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(32.89189, -209.02933, -5.79452),
	ang = Angle(0, 90, 0),
	fov = 10.646,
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
						["Model"] = "models/cotz/zona/m1a/w_m1a.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(38.115, 0.141, -7.097),
						["UniqueID"] = "5135679039",
						["Bone"] = "spine 2",
						["Name"] = "m1a",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1448400449",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_m1a@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2288978979",
	},
},
}
