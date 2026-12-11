ITEM.name = "Soyuz-TM STM-9 Gen.2"
ITEM.description = "Soyuz-TM STM-9 Gen.2, chambered for 9x19MM."
ITEM.longdesc = "A PCC carbine with excellent performance already \"out of the box\", manufactured by Soyuz-TM Arms. Designed with the participation of world bronze medalist in Semi-Auto Rifle Vadim Mikhailov. Accuracy, speed, comfort of recoil. Compatible with Glock 9x19 magazines."
ITEM.category = "ZONA Weapons (9x19mm)"

ITEM.model = "models/cotz/zona/stm9/w_stm9.mdl"

ITEM.price = 12750
ITEM.width = 3
ITEM.height = 2
ITEM.unloadedweight = 2
ITEM.bulletweight = 0.012

ITEM.class = "cw_cotz_zona_stm9"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(-4.39204, -204.93728, 0.02933),
	ang = Angle(0, 90, 0),
	fov = 8.663,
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
						["Model"] = "models/cotz/zona/stm9/w_stm9.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(0.463, -4.32, -5.333),
						["UniqueID"] = "4775171431",
						["Bone"] = "spine 2",
						["Name"] = "stm9",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1222294809",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_stm9@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2532083579",
	},
},
}
