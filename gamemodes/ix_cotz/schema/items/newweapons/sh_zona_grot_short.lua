ITEM.name = "MSBS Grot C10A2"
ITEM.description = "MSBS Grot C10A2, chambered for 5.56x45MM."
ITEM.longdesc = "The short Grot keeps the full receiver of the Polish rifle ahead of a compact handguard."
ITEM.category = "ZONA Weapons (5.56x45mm)"

ITEM.model = "models/cotz/zona/grot_short/w_grot_short.mdl"

ITEM.price = 29000
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 3.48
ITEM.bulletweight = 0.01133

ITEM.class = "cw_cotz_zona_grot_short"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(-12.98137, -205.67191, -4.4676),
	ang = Angle(0, 90, 0),
	fov = 6.711,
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
						["Model"] = "models/cotz/zona/grot_short/w_grot_short.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-7.584, -3.786, -10.763),
						["UniqueID"] = "1858100400",
						["Bone"] = "spine 2",
						["Name"] = "grot_short",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4743345358",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_grot_short@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3305860780",
	},
},
}
