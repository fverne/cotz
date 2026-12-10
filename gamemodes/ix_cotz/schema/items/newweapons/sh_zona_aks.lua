ITEM.name = "AKS-47"
ITEM.description = "AKS-47, chambered for 7.62x39MM."
ITEM.longdesc = "The Avtomat Kalashnikova, is a gas-operated assault rifle developed by Russian small-arms designer Mikhail Kalashnikov. After more than seven decades since its creation, the AK-47 and its variants remain one of the most popular and widely used firearms in the world due to their reliability under harsh conditions, low production cost, and ease of use. All AKS-47 rifles featured a downward-folding metal stock."
ITEM.category = "ZONA Weapons (7.62x39mm)"

ITEM.model = "models/cotz/zona/aks/w_aks.mdl"

ITEM.price = 18000
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 3.2
ITEM.bulletweight = 0.016

ITEM.class = "cw_cotz_zona_aks"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(-8.39094, -206.10924, -3.36273),
	ang = Angle(0, 90, 0),
	fov = 11.180,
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
						["Model"] = "models/cotz/zona/aks/w_aks.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-3.149, -3.267, -9.168),
						["UniqueID"] = "1605218242",
						["Bone"] = "spine 2",
						["Name"] = "aks",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4358170556",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_aks@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3655507422",
	},
},
}
