ITEM.name = "KS-23M Drozd"
ITEM.description = "KS-23M Drozd, chambered for 23x75mm."
ITEM.longdesc = "At its core, the KS-23 is a manually-actuated, pump-action \"shotgun\" that fires unique 23mm shells. Though, while displaying an appearance more akin to a shotgun, the Russians designated the KS-23 as a \"Special Carbine\" due to its large-caliber rifled 700mm barrel when compared to the standard smoothbore barrels of conventional shotguns. The Drozd is a more compact version of the KS-23, featuring both a slimmed down 510mm barrel and pistol grip in pleace of the stand buttstock."
ITEM.category = "GAMMA Weapons (23x75mm)"

ITEM.model = "models/cotz/gamma/world/w_ks23_kaban.mdl"

ITEM.price = 8000
ITEM.width = 6
ITEM.height = 1
ITEM.unloadedweight = 3.500
ITEM.bulletweight = 0.045

ITEM.class = "cw_cotz_gamma_ks23_kaban"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(5.02828, -286.20762, 0.11004),
	ang = Angle(0, 90, 0),
	fov = 7.699,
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
						["Model"] = "models/cotz/gamma/world/w_ks23_kaban.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(9.831, -5.608, -4.184),
						["UniqueID"] = "1958720917",
						["Bone"] = "spine 2",
						["Name"] = "ks23_kaban",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4575616491",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_ks23_kaban@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3205277577",
	},
},
}
