ITEM.name = "SVD \"Lynx\""
ITEM.description = "SVD \"Lynx\", chambered for 7.62x54MMR."
ITEM.longdesc = "One of the most iconic sniper rifles despite not technically being a sniper rifle, the SVD was intended to provide precise, suppressive fire on enemy positions as well as pick off high value targets. However, this squad-level DMR was eventually pressed into service as a sniper by those with access to nothing else. Relatively light, precise and well-balanced, it unfortunately loses out to dedicated sniper rifles in performance. Fit with a 1P59 \"Hyperon\" scope, the \"Lynx\" is a custom-built masterpiece befit for a marksman of equal prestige."
ITEM.category = "ZONA Weapons (7.62x54mmR)"

ITEM.model = "models/cotz/zona/svd_nimble/w_svd_nimble.mdl"

ITEM.price = 49200
ITEM.width = 6
ITEM.height = 1
ITEM.unloadedweight = 5.143
ITEM.bulletweight = 0.022

ITEM.class = "cw_cotz_zona_svd_nimble"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(13.83693, -205.07565, 3.03136),
	ang = Angle(0, 90, 0),
	fov = 15.179,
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
						["Model"] = "models/cotz/zona/svd_nimble/w_svd_nimble.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(18.245, -3.886, -0.343),
						["UniqueID"] = "4974837285",
						["Bone"] = "spine 2",
						["Name"] = "svd_nimble",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1013651035",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_svd_nimble@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2455292985",
	},
},
}
