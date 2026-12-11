ITEM.name = "KS-23 Short Barrel"
ITEM.description = "KS-23 Short Barrel, chambered for 23x75MM."
ITEM.longdesc = "At its core, the KS-23 is a manually-actuated, pump-action \"shotgun\" that fires unique 23mm shells. Though, while displaying an appearance more akin to a shotgun, the Russians designated the KS-23 as a \"Special Carbine\" due to its large-caliber rifled 700mm barrel when compared to the standard smoothbore barrels of conventional shotguns. The Shortie features a slimmed down 510mm barrel."
ITEM.category = "ZONA Weapons (23x75mm)"

ITEM.model = "models/cotz/zona/ks23_23_up/w_ks23_23_up.mdl"

ITEM.price = 8000
ITEM.width = 3
ITEM.height = 1
ITEM.unloadedweight = 3.53
ITEM.bulletweight = 0.045

ITEM.class = "cw_cotz_zona_ks23_23_up"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(5.54647, -207.48524, -5.05918),
	ang = Angle(0, 90, 0),
	fov = 9.071,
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
						["Model"] = "models/cotz/zona/ks23_23_up/w_ks23_23_up.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(10.874, -1.744, -9.347),
						["UniqueID"] = "5219134189",
						["Bone"] = "spine 2",
						["Name"] = "ks23_23_up",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1390174867",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_ks23_23_up@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2093654257",
	},
},
}
