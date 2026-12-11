ITEM.name = "Korth 4\" Barrel"
ITEM.description = "Korth 4\" Barrel, chambered for .45 ACP."
ITEM.longdesc = "A custom pistol made by the legendary, high-end firearms manufacturer, Korth. For some gun aficionados, nothing more needs to be said. Korth weapons are perhaps best known for having price tags that most people would find easier to associate with German cars than German guns, though the entry point is far more accessible. Simply put, Korth guns are legendary."
ITEM.category = "ZONA Weapons (.45 ACP)"

ITEM.model = "models/cotz/zona/korth/w_korth.mdl"

ITEM.price = 6600
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 1.14
ITEM.bulletweight = 0.02071

ITEM.class = "cw_cotz_zona_korth"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(0.68725, -205.05064, -0.64757),
	ang = Angle(0, 90, 0),
	fov = 2.629,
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
						["Model"] = "models/cotz/zona/korth/w_korth.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-6.457, 4.347, 3.261),
						["UniqueID"] = "5048998924",
						["Bone"] = "pelvis",
						["Name"] = "korth",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1493726322",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_korth@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2258546192",
	},
},
}
