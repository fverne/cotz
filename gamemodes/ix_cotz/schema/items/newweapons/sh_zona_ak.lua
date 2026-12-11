ITEM.name = "AK-47"
ITEM.description = "AK-47, chambered for 7.62x39MM."
ITEM.longdesc = "The Avtomat Kalashnikova, is a gas-operated assault rifle developed by Russian small-arms designer Mikhail Kalashnikov. After more than seven decades since its creation, the AK-47 and its variants remain one of the most popular and widely used firearms in the world due to their reliability under harsh conditions, low production cost, and ease of use."
ITEM.category = "ZONA Weapons (7.62x39mm)"

ITEM.model = "models/cotz/zona/ak/w_ak.mdl"

ITEM.price = 17000
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 3.3
ITEM.bulletweight = 0.016

ITEM.class = "cw_cotz_zona_ak"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(-10.24487, -206.1532, -3.85306),
	ang = Angle(0, 90, 0),
	fov = 10.608,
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
						["Model"] = "models/cotz/zona/ak/w_ak.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-4.938, -3.257, -9.861),
						["UniqueID"] = "1919107987",
						["Bone"] = "spine 2",
						["Name"] = "ak",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4673358829",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_ak@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3359119759",
	},
},
}
