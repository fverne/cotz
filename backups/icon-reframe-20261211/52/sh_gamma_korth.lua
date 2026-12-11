ITEM.name = "Korth Custom 4"
ITEM.description = "Korth Custom 4, chambered for .45 ACP."
ITEM.longdesc = "A custom pistol made by the legendary, high-end firearms manufacturer, Korth. For some gun aficionados, nothing more needs to be said. Korth weapons are perhaps best known for having price tags that most people would find easier to associate with German cars than German guns, though the entry point is far more accessible. Simply put, Korth guns are legendary."
ITEM.category = "GAMMA Weapons (.45 ACP)"

ITEM.model = "models/cotz/gamma/world/w_korth.mdl"

ITEM.price = 6600
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 1.140
ITEM.bulletweight = 0.020714286

ITEM.class = "cw_cotz_gamma_korth"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(2.17787, -228.23029, 0.66045),
	ang = Angle(0, 90, 0),
	fov = 2.350,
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
						["Model"] = "models/cotz/gamma/world/w_korth.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-8.042, 5.696, 2.237),
						["UniqueID"] = "3445655025",
						["Bone"] = "pelvis",
						["Name"] = "korth",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3113848207",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_korth@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1730893805",
	},
},
}
