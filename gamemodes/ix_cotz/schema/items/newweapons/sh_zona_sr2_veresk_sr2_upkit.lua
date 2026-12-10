ITEM.name = "SR-2M Veresk (Upgraded)"
ITEM.description = "SR-2M Veresk (Upgraded), chambered for 9x21MM."
ITEM.longdesc = "A Russian submachine gun created as a compact weapon capable of engaging enemies wearing Russian class-II body armor and soft-skinned vehicles at distances up to 200 meters. The SR-2M is a modified version with a forward pistol grip under the handguard and a fully-foldable stock. This model has been extensively modified."
ITEM.category = "ZONA Weapons (9x21mm)"

ITEM.model = "models/cotz/zona/sr2_veresk_sr2_upkit/w_sr2_veresk_sr2_upkit.mdl"

ITEM.price = 18000
ITEM.width = 3
ITEM.height = 2
ITEM.unloadedweight = 2.1
ITEM.bulletweight = 0.01714

ITEM.class = "cw_cotz_zona_sr2_veresk_sr2_upkit"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(3.25684, -204.92259, -5.14167),
	ang = Angle(0, 90, 0),
	fov = 7.784,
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
						["Model"] = "models/cotz/zona/sr2_veresk_sr2_upkit/w_sr2_veresk_sr2_upkit.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(8.636, -4.337, -9.628),
						["UniqueID"] = "2690975123",
						["Bone"] = "spine 2",
						["Name"] = "sr2_veresk_sr2_upkit",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3297512941",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_sr2_veresk_sr2_upkit@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4734965647",
	},
},
}
