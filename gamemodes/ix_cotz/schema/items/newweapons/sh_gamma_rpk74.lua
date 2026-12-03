ITEM.name = "RPK-74"
ITEM.description = "RPK-74, chambered for 5.45x39mm."
ITEM.longdesc = "A light machine gun developed by Mikhail Kalashnikov as part of Soviet efforts to standardize the armory of the Red Army, the RPK replaced the RPD and is still in use as of present day. The RPK-74 features a large amount of improvements, including but not limited to an improved barrel, a new gas block for improved muzzle velocity and a bipod."
ITEM.category = "GAMMA Weapons (5.45x39mm)"

ITEM.model = "models/cotz/gamma/world/rpk74.mdl"

ITEM.price = 37500
ITEM.width = 6
ITEM.height = 2
ITEM.unloadedweight = 4.8
ITEM.bulletweight = 0.010666667

ITEM.class = "cw_cotz_gamma_rpk74"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(10.60464, -260.76791, -0.85865),
	ang = Angle(0, 90, 0),
	fov = 9.996,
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
						["Model"] = "models/cotz/gamma/world/rpk74.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(15.472, -5.48, -4.451),
						["UniqueID"] = "4521063229",
						["Bone"] = "spine 2",
						["Name"] = "rpk74",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2038373187",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_rpk74@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2804214049",
	},
},
}
