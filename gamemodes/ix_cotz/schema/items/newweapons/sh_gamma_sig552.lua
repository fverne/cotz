ITEM.name = "SIG SG 550 (SIG552)"
ITEM.description = "SIG SG 550 (SIG552), chambered for 5.56x45mm."
ITEM.longdesc = "A marksman variant of the popular SG 550 rifle, the 550-1 constitutes a perfect middle ground between a sniper and an assault rifle while retaining the strong points of both types of weaponry. Though it is somewhat lacking in stopping power and accuracy when compared to a dedicated sniper rifle, it retains the reliability and build quality of the SG 550."
ITEM.category = "GAMMA Weapons (5.56x45mm)"

ITEM.model = "models/cotz/gamma/world/w_sig552.mdl"

ITEM.price = 24000
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 4.1
ITEM.bulletweight = 0.011333333

ITEM.class = "cw_cotz_gamma_sig552"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(5.86599, -162.99918, 0.48294),
	ang = Angle(0, 90, 0),
	fov = 11.901,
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
						["Model"] = "models/cotz/gamma/world/w_sig552.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(12.846, -4.63, -3.241),
						["UniqueID"] = "2100577799",
						["Bone"] = "spine 2",
						["Name"] = "sig552",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3913076345",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_sig552@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "5224469531",
	},
},
}
