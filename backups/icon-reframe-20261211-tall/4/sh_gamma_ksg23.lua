ITEM.name = "KSG-23"
ITEM.description = "KSG-23, chambered for 23x75mm."
ITEM.longdesc = "At its core, the KS-23 is a manually-actuated, pump-action \"shotgun\" that fires unique 23mm shells. Though, while displaying an appearance more akin to a shotgun, the Russians designated the KS-23 as a \"Special Carbine\" due to its large-caliber rifled 700mm barrel when compared to the standard smoothbore barrels of conventional shotguns."
ITEM.category = "GAMMA Weapons (23x75mm)"

ITEM.model = "models/cotz/gamma/world/w_ksg23.mdl"

ITEM.price = 11500
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 3.1
ITEM.bulletweight = 0.045

ITEM.class = "cw_cotz_gamma_ksg23"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(1.24164, -201.395, 2.26248),
	ang = Angle(0, 90, 0),
	fov = 14.298,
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
						["Model"] = "models/cotz/gamma/world/w_ksg23.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(5.824, -5.121, -2.473),
						["UniqueID"] = "3216733582",
						["Bone"] = "spine 2",
						["Name"] = "ksg23",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2746654192",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_ksg23@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2047895442",
	},
},
}
