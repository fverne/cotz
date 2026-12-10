ITEM.name = "Baikal MP-43 Long"
ITEM.description = "Baikal MP-43 Long, chambered for 12 Gauge."
ITEM.longdesc = "The MP-43 shotgun is a classic double-barreled break-action shotgun renowned for its simplicity, reliability, and affordability. Produced by the Izhevsk Mechanical Plant in Russia, it is favored by hunters and sport shooters worldwide. The shotgun is available in various configurations, including side-by-side and over-and-under, catering to different preferences. Its robust construction and timeless design make it a popular choice for hunting small game, bird shooting, and sporting clays. The MP-43's reputation for durability and ease of maintenance has solidified its status as a trusted companion for outdoor enthusiasts. This version features a longer barrel, which increases range and decreases dispersion."
ITEM.category = "ZONA Weapons (12 Gauge)"

ITEM.model = "models/cotz/zona/mp43_long/w_mp43_long.mdl"

ITEM.price = 4400
ITEM.width = 3
ITEM.height = 1
ITEM.unloadedweight = 3.4
ITEM.bulletweight = 0.045

ITEM.class = "cw_cotz_zona_mp43_long"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(22.11098, -205.03093, -2.91879),
	ang = Angle(0, 90, 0),
	fov = 13.552,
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
						["Model"] = "models/cotz/zona/mp43_long/w_mp43_long.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(27.126, -3.94, -5.343),
						["UniqueID"] = "4428127736",
						["Bone"] = "spine 2",
						["Name"] = "mp43_long",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1544107398",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_mp43_long@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2979721188",
	},
},
}
