ITEM.name = "Baikal MP-43"
ITEM.description = "Baikal MP-43, chambered for 12 Gauge."
ITEM.longdesc = "The MP-43 shotgun is a classic double-barreled break-action shotgun renowned for its simplicity, reliability, and affordability. Produced by the Izhevsk Mechanical Plant in Russia, it is favored by hunters and sport shooters worldwide. The shotgun is available in various configurations, including side-by-side and over-and-under, catering to different preferences. Its robust construction and timeless design make it a popular choice for hunting small game, bird shooting, and sporting clays. The MP-43's reputation for durability and ease of maintenance has solidified its status as a trusted companion for outdoor enthusiasts."
ITEM.category = "ZONA Weapons (12 Gauge)"

ITEM.model = "models/cotz/zona/mp43/w_mp43.mdl"

ITEM.price = 4400
ITEM.width = 3
ITEM.height = 1
ITEM.unloadedweight = 3
ITEM.bulletweight = 0.045

ITEM.class = "cw_cotz_zona_mp43"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(17.72766, -204.98114, -2.86135),
	ang = Angle(0, 90, 0),
	fov = 10.899,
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
						["Model"] = "models/cotz/zona/mp43/w_mp43.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(22.764, -4.045, -5.768),
						["UniqueID"] = "2805048979",
						["Bone"] = "spine 2",
						["Name"] = "mp43",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3276304109",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_mp43@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4519277711",
	},
},
}
