ITEM.name = "Molot OP-SKS Carbine"
ITEM.description = "Molot OP-SKS Carbine, chambered for 7.62x39MM."
ITEM.longdesc = "A modern civilian variant of the SKS carbine, manufactured by Molot Arms for the Russian sporting and hunting market. The OP-SKS features a reinforced wood stock, improved finish, and can be fitted with a Side-Rail Mount and a Muzzle Thread Adapter to accept optics and modern suppressors."
ITEM.category = "ZONA Weapons (7.62x39mm)"

ITEM.model = "models/cotz/zona/sks_modern/w_sks_modern.mdl"

ITEM.price = 13500
ITEM.width = 5
ITEM.height = 1
ITEM.unloadedweight = 3.75
ITEM.bulletweight = 0.016

ITEM.class = "cw_cotz_zona_sks_modern"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(7.3293, -205.09279, -0.71106),
	ang = Angle(0, 90, 0),
	fov = 11.050,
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
						["Model"] = "models/cotz/zona/sks_modern/w_sks_modern.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(12.191, -4.027, -4.78),
						["UniqueID"] = "1999384729",
						["Bone"] = "spine 2",
						["Name"] = "sks_modern",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4618250471",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_sks_modern@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3177126533",
	},
},
}
