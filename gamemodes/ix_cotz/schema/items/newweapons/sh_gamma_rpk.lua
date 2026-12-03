ITEM.name = "RPK"
ITEM.description = "RPK, chambered for 7.62x39mm."
ITEM.longdesc = "A light machine gun developed by Mikhail Kalashnikov as part of Soviet efforts to standardize the armory of the Red Army, the RPK replaced the RPD and is still in use as of present day. Featuring a similar design layout to the Kalashnikov series of rifles, it boasts modifications to increase its effective range and accuracy. It is also equipped with an improved barrel to improve sustained fire capability; a common issue with the RPD."
ITEM.category = "GAMMA Weapons (7.62x39mm)"

ITEM.model = "models/cotz/gamma/world/w_rpk.mdl"

ITEM.price = 35000
ITEM.width = 6
ITEM.height = 2
ITEM.unloadedweight = 4.8
ITEM.bulletweight = 0.016

ITEM.class = "cw_cotz_gamma_rpk"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(10.52016, -273.79292, -0.34678),
	ang = Angle(0, 90, 0),
	fov = 9.724,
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
						["Angles"] = Angle(6.329, -179.248, -178.796),
						["Model"] = "models/cotz/gamma/world/w_rpk.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(15.338, -5.461, -4.034),
						["UniqueID"] = "5210050133",
						["Bone"] = "spine 2",
						["Name"] = "rpk",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1382417963",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_rpk@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2084584521",
	},
},
}
