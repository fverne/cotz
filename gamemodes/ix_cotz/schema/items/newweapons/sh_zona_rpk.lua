ITEM.name = "RPK"
ITEM.description = "RPK, chambered for 7.62x39MM."
ITEM.longdesc = "A light machine gun developed by Mikhail Kalashnikov as part of Soviet efforts to standardize the armory of the Red Army, the RPK replaced the RPD and is still in use as of present day. Featuring a similar design layout to the Kalashnikov series of rifles, it boasts modifications to increase its effective range and accuracy. It is also equipped with an improved barrel to improve sustained fire capability; a common issue with the RPD."
ITEM.category = "ZONA Weapons (7.62x39mm)"

ITEM.model = "models/cotz/zona/rpk/w_rpk.mdl"

ITEM.price = 35000
ITEM.width = 6
ITEM.height = 2
ITEM.unloadedweight = 3.3
ITEM.bulletweight = 0.016

ITEM.class = "cw_cotz_zona_rpk"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(-13.87102, -205.66696, -3.93965),
	ang = Angle(0, 90, 0),
	fov = 13.028,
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
						["Model"] = "models/cotz/zona/rpk/w_rpk.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-8.527, -3.792, -10.336),
						["UniqueID"] = "4300877474",
						["Bone"] = "spine 2",
						["Name"] = "rpk",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1679746780",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_rpk@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3129285822",
	},
},
}
