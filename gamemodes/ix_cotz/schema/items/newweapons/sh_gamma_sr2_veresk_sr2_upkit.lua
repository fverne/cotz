ITEM.name = "SR-2M Veresk \"Tactical\""
ITEM.description = "SR-2M Veresk \"Tactical\", chambered for 9x21mm."
ITEM.longdesc = "A Russian submachine gun created as a compact weapon capable of engaging enemies wearing Russian class-II body armor and soft-skinned vehicles at distances up to 200 meters. The SR-2M is a modified version with a forward pistol grip under the handguard and a fully-foldable stock. This model has been extensively modified."
ITEM.category = "GAMMA Weapons (9x21mm)"

ITEM.model = "models/cotz/gamma/world/w_sr2_veresk_sr2_upkit.mdl"

ITEM.price = 18000
ITEM.width = 3
ITEM.height = 2
ITEM.unloadedweight = 2.100
ITEM.bulletweight = 0.010555556

ITEM.class = "cw_cotz_gamma_sr2_veresk_sr2_upkit"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(-3.08597, -171.69723, 0.30544),
	ang = Angle(0, 90, 0),
	fov = 9.253,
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
						["Model"] = "models/cotz/gamma/world/w_sr2_veresk_sr2_upkit.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(1.736, -4.888, -4.902),
						["UniqueID"] = "2935773930",
						["Bone"] = "spine 2",
						["Name"] = "sr2_veresk_sr2_upkit",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3673535124",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_sr2_veresk_sr2_upkit@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4375671030",
	},
},
}
