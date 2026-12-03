ITEM.name = "KS-23M \"Vorkuta\""
ITEM.description = "KS-23M \"Vorkuta\", chambered for 23x75mm."
ITEM.longdesc = "At its core, the KS-23 is a manually-actuated, pump-action \"shotgun\" that fires unique 23mm shells. Though, while displaying an appearance more akin to a shotgun, the Russians designated the KS-23 as a \"Special Carbine\" due to its large-caliber rifled 700mm barrel when compared to the standard smoothbore barrels of conventional shotguns."
ITEM.category = "GAMMA Weapons (23x75mm)"

ITEM.model = "models/cotz/gamma/world/w_ks23_vorkuta.mdl"

ITEM.price = 8000
ITEM.width = 4
ITEM.height = 1
ITEM.unloadedweight = 3.9
ITEM.bulletweight = 0.045

ITEM.class = "cw_cotz_gamma_ks23_vorkuta"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(5.84133, -181.92158, -0.07471),
	ang = Angle(0, 90, 0),
	fov = 9.829,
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
						["Model"] = "models/cotz/gamma/world/w_ks23_vorkuta.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(10.654, -5.076, -4.289),
						["UniqueID"] = "1132652500",
						["Bone"] = "spine 2",
						["Name"] = "ks23_vorkuta",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4956499882",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_ks23_vorkuta@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4183291336",
	},
},
}
