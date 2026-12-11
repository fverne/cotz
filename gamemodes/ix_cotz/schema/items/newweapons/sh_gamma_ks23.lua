ITEM.name = "KS-23"
ITEM.description = "KS-23, chambered for 23x75mm."
ITEM.longdesc = "At its core, the KS-23 is a manually-actuated, pump-action \"shotgun\" that fires unique 23mm shells. Though, while displaying an appearance more akin to a shotgun, the Russians designated the KS-23 as a \"Special Carbine\" due to its large-caliber rifled 700mm barrel when compared to the standard smoothbore barrels of conventional shotguns."
ITEM.category = "GAMMA Weapons (23x75mm)"

ITEM.model = "models/cotz/gamma/world/w_ks23.mdl"

ITEM.price = 8000
ITEM.width = 6
ITEM.height = 1
ITEM.unloadedweight = 3.85
ITEM.bulletweight = 0.045

ITEM.class = "cw_cotz_gamma_ks23"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(8.23781, -265.18486, -0.38544),
	ang = Angle(0, 90, 0),
	fov = 11.373,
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
						["Model"] = "models/cotz/gamma/world/w_ks23.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(13.075, -5.497, -4.324),
						["UniqueID"] = "4129848073",
						["Bone"] = "spine 2",
						["Name"] = "ks23",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2454819703",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_ks23@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1014190357",
	},
},
}
