ITEM.name = "RPK-74N"
ITEM.description = "RPK-74N, chambered for 5.45x39MM."
ITEM.longdesc = "A light machine gun developed by Mikhail Kalashnikov as part of Soviet efforts to standardize the armory of the Red Army, the RPK replaced the RPD and is still in use as of present day. The RPK-74 features a large amount of improvements, including but not limited to an improved barrel, a new gas block for improved muzzle velocity and a bipod."
ITEM.category = "ZONA Weapons (5.45x39mm)"

ITEM.model = "models/cotz/zona/rpk74/w_rpk74.mdl"

ITEM.price = 37500
ITEM.width = 6
ITEM.height = 2
ITEM.unloadedweight = 3.3
ITEM.bulletweight = 0.01067

ITEM.class = "cw_cotz_zona_rpk74"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(-14.0594, -205.6936, -4.5023),
	ang = Angle(0, 90, 0),
	fov = 12.759,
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
						["Model"] = "models/cotz/zona/rpk74/w_rpk74.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-8.652, -3.779, -10.917),
						["UniqueID"] = "3974564544",
						["Bone"] = "spine 2",
						["Name"] = "rpk74",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2568094398",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_rpk74@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1186218204",
	},
},
}
