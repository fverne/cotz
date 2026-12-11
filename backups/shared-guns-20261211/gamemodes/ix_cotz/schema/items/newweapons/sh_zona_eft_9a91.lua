ITEM.name = "KBP 9A-91"
ITEM.description = "KBP 9A-91, chambered for 9x39MM."
ITEM.longdesc = "The 9A-91 is a compact 9x39mm caliber assault rifle designed as a more technologically advanced analog and competitor of the SR-3 \"Vikhr\" assault rifle. Manufactured by Tula KBP Instrument Design Bureau."
ITEM.category = "ZONA Weapons (9x39mm)"

ITEM.model = "models/cotz/zona/eft_9a91/w_eft_9a91.mdl"

ITEM.price = 38000
ITEM.width = 4
ITEM.height = 2
ITEM.unloadedweight = 2.5
ITEM.bulletweight = 0.02467

ITEM.class = "cw_cotz_zona_eft_9a91"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(2.22673, -208.08979, -4.2935),
	ang = Angle(0, 90, 0),
	fov = 11.024,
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
						["Model"] = "models/cotz/zona/eft_9a91/w_eft_9a91.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(7.484, -1.167, -8.965),
						["UniqueID"] = "3010715160",
						["Bone"] = "spine 2",
						["Name"] = "eft_9a91",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3615307366",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_eft_9a91@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4448513028",
	},
},
}
