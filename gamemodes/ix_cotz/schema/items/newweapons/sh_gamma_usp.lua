ITEM.name = "HK MK23"
ITEM.description = "HK MK23, chambered for .45 ACP."
ITEM.longdesc = "Originally designed for the American market, the United States law enforcement and military provided much of the design criteria for the USP. Used by many police and special forces units worldwide, the Universal Self-Loading Pistol is known as an accurate and reliable handgun able to withstand extreme punishment and adverse conditions."
ITEM.category = "GAMMA Weapons (.45 ACP)"

ITEM.model = "models/cotz/gamma/world/w_usp.mdl"

ITEM.price = 7400
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 1.21
ITEM.bulletweight = 0.020714286

ITEM.class = "cw_cotz_gamma_usp"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(2.41272, -195.9832, 0.70077),
	ang = Angle(0, 90, 0),
	fov = 2.895,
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
						["Model"] = "models/cotz/gamma/world/w_usp.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-7.886, 5.853, 2.029),
						["UniqueID"] = "2976034891",
						["Bone"] = "pelvis",
						["Name"] = "usp",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3583469621",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_usp@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4482505303",
	},
},
}
