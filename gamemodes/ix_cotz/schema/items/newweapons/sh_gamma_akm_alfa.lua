ITEM.name = "AK Alfa"
ITEM.description = "AK Alfa, chambered for 7.62x39mm."
ITEM.longdesc = "Developed by a team of engineers and hand-picked Israel Defense Force snipers, the AK Alfa was built on the foundation of the AK and redesigned with the sole purpose of providing outstanding performance on the battlefield in an attempt to improve the ergonomics of the AK rifle while maintaining its reliability and ease of maintenance."
ITEM.category = "GAMMA Weapons (7.62x39mm)"

ITEM.model = "models/cotz/gamma/world/w_akm_alfa.mdl"

ITEM.price = 19250
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 3.5
ITEM.bulletweight = 0.016

ITEM.class = "cw_cotz_gamma_akm_alfa"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(5.88671, -203.65294, 0.19413),
	ang = Angle(0, 90, 0),
	fov = 10.440,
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
						["Model"] = "models/cotz/gamma/world/w_akm_alfa.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(10.673, -5.467, -4.009),
						["UniqueID"] = "1747829205",
						["Bone"] = "spine 2",
						["Name"] = "akm_alfa",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4232337835",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_akm_alfa@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3529673673",
	},
},
}
