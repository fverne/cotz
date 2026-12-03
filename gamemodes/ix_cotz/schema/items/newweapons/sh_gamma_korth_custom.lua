ITEM.name = "Kimber Rapide .45 ACP"
ITEM.description = "Kimber Rapide, chambered for .45 ACP."
ITEM.longdesc = "A custom pistol made by the legendary, high-end firearms manufacturer, Korth. For some gun aficionados, nothing more needs to be said. Korth weapons are perhaps best known for having price tags that most people would find easier to associate with German cars than German guns, though the entry point is far more accessible. Simply put, Korth guns are legendary."
ITEM.category = "GAMMA Weapons (.45 ACP)"

ITEM.model = "models/cotz/gamma/world/w_korth_custom.mdl"

ITEM.price = 6600
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 1.420
ITEM.bulletweight = 0.020714286

ITEM.class = "cw_cotz_gamma_korth_custom"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(3.04229, -266.66198, 0.47306),
	ang = Angle(0, 90, 0),
	fov = 2.715,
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
						["Angles"] = Angle(-21.645, -95.326, -30.628),
						["Model"] = "models/cotz/gamma/world/w_korth_custom.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-7.969, 6.579, 2.125),
						["UniqueID"] = "4918990168",
						["Bone"] = "pelvis",
						["Name"] = "korth_custom",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1095187750",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_korth_custom@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2405238596",
	},
},
}
