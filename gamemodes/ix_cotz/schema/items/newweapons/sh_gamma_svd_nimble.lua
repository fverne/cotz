ITEM.name = "SVD (Nimble)"
ITEM.description = "SVD (Nimble), chambered for 7.62x54mmR."
ITEM.longdesc = "One of the most iconic sniper rifles despite not technically being a sniper rifle, the SVD was intended to provide precise, suppressive fire on enemy positions as well as pick off high value targets. However, this squad-level DMR was eventually pressed into service as a sniper by those with access to nothing else. Relatively light, precise and well-balanced, it unfortunately loses out to dedicated sniper rifles in performance. Fit with a 1P59 \"Hyperon\" scope, the \"Lynx\" is a custom-built masterpiece befit for a marksman of equal prestige."
ITEM.category = "GAMMA Weapons (7.62x54mmR)"

ITEM.model = "models/cotz/gamma/world/w_svd_nimble.mdl"

ITEM.price = 49200
ITEM.width = 6
ITEM.height = 1
ITEM.unloadedweight = 3.91
ITEM.bulletweight = 0.022

ITEM.class = "cw_cotz_gamma_svd_nimble"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(16.36395, -318.82289, 3.15711),
	ang = Angle(0, 90, 0),
	fov = 12.001,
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
						["Model"] = "models/cotz/gamma/world/w_svd_nimble.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(16.904, -4.154, -1.638),
						["UniqueID"] = "3160686414",
						["Bone"] = "spine 2",
						["Name"] = "svd_nimble",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2827802416",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_svd_nimble@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1983319378",
	},
},
}
