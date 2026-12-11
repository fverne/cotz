ITEM.name = "RG-6"
ITEM.description = "RG-6, chambered for 40MM."
ITEM.longdesc = "The RG-6 (index 6G30) was in development between 1993 and 1994 by the TSKIB SOO. The new stand-alone, rapid-firing multi-shot launcher was required to increase the firepower of the infantry during the urban combat, due to recent small scale conflicts, such as the Chechen Wars. The RG-6 entered limited production by mid-1990s and is now in use by various elements of the Russian Army and special forces, as well as by special forces in MVD (Internal Affairs Ministry). The RG-6 is designed to fire all standard 40mm caseless grenades, available for general issue underbarrel launchers, such as GP-25 and GP-30. These rounds include VOG-25 fragmentation grenade, VOG-25P bouncing fragmentation grenade and \"Gvozd\" (Nail) nonlethal tear gas grenade for riot control. The drum is also front-loaded. Widely used for rapid suppression of enemy firing positions and, when in the open, attacking defended fixed targets or fighting particularly tough mutants."
ITEM.category = "ZONA Weapons (40MM)"

ITEM.model = "models/cotz/zona/rg_6/w_rg_6.mdl"

ITEM.price = 8000
ITEM.width = 4
ITEM.height = 1
ITEM.unloadedweight = 6.2
ITEM.bulletweight = 0.26

ITEM.class = "cw_cotz_zona_rg_6"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(4.4123, -204.97468, -0.60814),
	ang = Angle(0, 90, 0),
	fov = 10.867,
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
						["Model"] = "models/cotz/zona/rg_6/w_rg_6.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(9.282, -4.181, -4.997),
						["UniqueID"] = "3854992388",
						["Bone"] = "spine 2",
						["Name"] = "rg_6",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2175503482",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_rg_6@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1276728856",
	},
},
}
