ITEM.name = "RPK-16 5.45x39 light machine gun"
ITEM.description = "RPK-16 5.45x39 light machine gun, chambered for 5.45x39MM."
ITEM.longdesc = "Newest Russian light machine gun - RPK-16 chambered in 5.45x39mm rounds. Key features of this kind of weapon are - quick detachable barrels, enhanced ergonomics, weaver rails on a handguard and dust cover."
ITEM.category = "ZONA Weapons (5.45x39mm)"

ITEM.model = "models/cotz/zona/rpk74_16/w_rpk74_16.mdl"

ITEM.price = 24000
ITEM.width = 4
ITEM.height = 2
ITEM.unloadedweight = 3.872
ITEM.bulletweight = 0.01067

ITEM.class = "cw_cotz_zona_rpk74_16"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(7.04042, -205.04432, -1.45558),
	ang = Angle(0, 90, 0),
	fov = 10.358,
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
						["Model"] = "models/cotz/zona/rpk74_16/w_rpk74_16.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(11.987, -4.094, -5.55),
						["UniqueID"] = "5052765576",
						["Bone"] = "spine 2",
						["Name"] = "rpk74_16",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1497759222",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_rpk74_16@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2271233940",
	},
},
}
