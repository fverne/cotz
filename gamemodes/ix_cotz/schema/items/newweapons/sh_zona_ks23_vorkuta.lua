ITEM.name = "KS-23M \"Vorkuta\""
ITEM.description = "KS-23M \"Vorkuta\", chambered for 23x75MM."
ITEM.longdesc = "At its core, the KS-23 is a manually-actuated, pump-action \"shotgun\" that fires unique 23mm shells. Though, while displaying an appearance more akin to a shotgun, the Russians designated the KS-23 as a \"Special Carbine\" due to its large-caliber rifled 700mm barrel when compared to the standard smoothbore barrels of conventional shotguns."
ITEM.category = "ZONA Weapons (23x75mm)"

ITEM.model = "models/cotz/zona/ks23_vorkuta/w_ks23_vorkuta.mdl"

ITEM.price = 8000
ITEM.width = 6
ITEM.height = 1
ITEM.unloadedweight = 3.9
ITEM.bulletweight = 0.045

ITEM.class = "cw_cotz_zona_ks23_vorkuta"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(2.82425, -207.64795, -4.84069),
	ang = Angle(0, 90, 0),
	fov = 11.196,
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
						["Model"] = "models/cotz/zona/ks23_vorkuta/w_ks23_vorkuta.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(8.084, -1.601, -8.898),
						["UniqueID"] = "3151330460",
						["Bone"] = "spine 2",
						["Name"] = "ks23_vorkuta",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2812056802",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_ks23_vorkuta@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1980386944",
	},
},
}
