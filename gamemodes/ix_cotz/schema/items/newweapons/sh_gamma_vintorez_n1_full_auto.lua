ITEM.name = "VSS Vintorez (N1) (Full-Auto)"
ITEM.description = "VSS Vintorez (N1) fitted with a full-auto selector."
ITEM.longdesc = "The modified VSS Vintorez (N1) can fire a continuous string while the trigger is held. The selector retains the single-shot setting."
ITEM.category = "GAMMA Weapons (9x39mm)"

ITEM.model = "models/cotz/gamma/world/vintorez_n1.mdl"

ITEM.price = 45000
ITEM.width = 5
ITEM.height = 1
ITEM.unloadedweight = 2.59
ITEM.bulletweight = 0.026428571

ITEM.class = "cw_cotz_gamma_vintorez_n1_full_auto"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(5.31907, -208.47384, 0.9149),
	ang = Angle(0, 90, 0),
	fov = 10.720,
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
						["Angles"] = Angle(4.247, -179.51, -179.139),
						["Model"] = "models/cotz/gamma/world/vintorez_n1.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(10.064, -4.765, -3.085),
						["UniqueID"] = "1300532508",
						["Bone"] = "spine 2",
						["Name"] = "vintorez_n1",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "278970361",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_vintorez_n1_full_auto@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3862666977",
	},
},
}
