ITEM.name = "G36c Spec. Op"
ITEM.description = "G36c Spec. Op, chambered for 5.56x45mm."
ITEM.longdesc = "A short G36C with the rifle's integrated carry-handle optic and a reflex sight above it."
ITEM.category = "GAMMA Weapons (5.56x45mm)"

ITEM.model = "models/cotz/gamma/world/w_g36v_rwap_cut_kit.mdl"

ITEM.price = 24900
ITEM.width = 4
ITEM.height = 2
ITEM.unloadedweight = 3.72
ITEM.bulletweight = 0.011333333

ITEM.class = "cw_cotz_gamma_g36v_rwap_cut_kit"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(2.15223, -197.73918, 1.03568),
	ang = Angle(0, 90, 0),
	fov = 9.299,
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
						["Model"] = "models/cotz/gamma/world/w_g36v_rwap_cut_kit.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(6.86, -4.68, -3.601),
						["UniqueID"] = "4904848743",
						["Bone"] = "spine 2",
						["Name"] = "g36v_rwap_cut_kit",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1075774745",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_g36v_rwap_cut_kit@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2391097211",
	},
},
}
