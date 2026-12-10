ITEM.name = "Korth 6\" Barrel"
ITEM.description = "Korth 6\" Barrel, chambered for .45 ACP."
ITEM.longdesc = "A custom pistol made by the legendary, high-end firearms manufacturer, Korth. For some gun aficionados, nothing more needs to be said. Korth weapons are perhaps best known for having price tags that most people would find easier to associate with German cars than German guns, though the entry point is far more accessible. Simply put, Korth guns are legendary."
ITEM.category = "ZONA Weapons (.45 ACP)"

ITEM.model = "models/cotz/zona/korth_custom/w_korth_custom.mdl"

ITEM.price = 6600
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 1.42
ITEM.bulletweight = 0.02071

ITEM.class = "cw_cotz_zona_korth_custom"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(-0.41979, -205.04789, -0.54786),
	ang = Angle(0, 90, 0),
	fov = 3.237,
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
						["Angles"] = Angle(-21.647, -95.327, -30.627),
						["Model"] = "models/cotz/zona/korth_custom/w_korth_custom.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-6.608, 3.296, 3.591),
						["UniqueID"] = "2850057744",
						["Bone"] = "pelvis",
						["Name"] = "korth_custom",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3189352046",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_korth_custom@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4557855756",
	},
},
}
