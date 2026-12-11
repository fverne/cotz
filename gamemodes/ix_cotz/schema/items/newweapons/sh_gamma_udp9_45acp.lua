ITEM.name = "UDP-9 Carbine (.45 ACP)"
ITEM.description = "UDP-9 Carbine converted to fire .45 ACP ammunition."
ITEM.longdesc = "The conversion takes .45 ACP ammunition. Check the chambering before loading rounds intended for a standard UDP-9 Carbine."
ITEM.category = "GAMMA Weapons (.45 ACP)"

ITEM.model = "models/cotz/gamma/world/w_udp9.mdl"

ITEM.price = 12750
ITEM.width = 3
ITEM.height = 2
ITEM.unloadedweight = 2.26
ITEM.bulletweight = 0.020714286

ITEM.class = "cw_cotz_gamma_udp9_45acp"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(1.29936, -220.26584, 0.43917),
	ang = Angle(0, 90, 0),
	fov = 5.925,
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
						["Model"] = "models/cotz/gamma/world/w_udp9.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(9.149, -5.405, -3.621),
						["UniqueID"] = "1804776640",
						["Bone"] = "spine 2",
						["Name"] = "udp9",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "993423239",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_udp9_45acp@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "104867632",
	},
},
}
