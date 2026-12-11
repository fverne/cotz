ITEM.name = "Makarov PMM"
ITEM.description = "Makarov PMM, chambered for 9x18mm."
ITEM.longdesc = "A redesign of the legendary Makarov, the PMM uses a 25% increase in gas pressure to significantly increase muzzle velocity and features a larger 12-round magazine while keeping the same simplicity, ease of manufacturing and accuracy of the PM. Though, even with these changes slightly bridging the gap between itself and modern pistols, it still loses out in terms of weight and general performance. This model features a threaded barrel."
ITEM.category = "GAMMA Weapons (9x18mm)"

ITEM.model = "models/cotz/gamma/world/w_pmm_bas.mdl"

ITEM.price = 1100
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 0.76
ITEM.bulletweight = 0.010666667

ITEM.class = "cw_cotz_gamma_pmm_bas"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(1.95369, -204.01911, 0.65903),
	ang = Angle(0, 90, 0),
	fov = 2.672,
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
						["Angles"] = Angle(-21.645, -95.326, -30.628),
						["Model"] = "models/cotz/gamma/world/w_pmm_bas.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-7.915, 5.443, 2.238),
						["UniqueID"] = "3218500236",
						["Bone"] = "pelvis",
						["Name"] = "pmm_bas",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2744886002",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_pmm_bas@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2047434896",
	},
},
}
