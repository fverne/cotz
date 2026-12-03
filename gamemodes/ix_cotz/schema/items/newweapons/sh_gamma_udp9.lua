ITEM.name = "UDP-9 Carbine"
ITEM.description = "UDP-9 Carbine, chambered for 9x19mm."
ITEM.longdesc = "A straight-pull charging handle and an AR-style lower turn this carbine into a pistol-calibre rifle."
ITEM.category = "GAMMA Weapons (9x19mm)"

ITEM.model = "models/cotz/gamma/world/udp9.mdl"

ITEM.price = 12750
ITEM.width = 3
ITEM.height = 2
ITEM.unloadedweight = 2.52
ITEM.bulletweight = 0.008

ITEM.class = "cw_cotz_gamma_udp9"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(4.362, -220.26584, 0.43917),
	ang = Angle(0, 90, 0),
	fov = 7.552,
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
						["Angles"] = Angle(4.247, -179.51, -179.139),
						["Model"] = "models/cotz/gamma/world/udp9.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(9.149, -5.405, -3.621),
						["UniqueID"] = "3223224116",
						["Bone"] = "spine 2",
						["Name"] = "udp9",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2756941642",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_udp9@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2054245672",
	},
},
}
