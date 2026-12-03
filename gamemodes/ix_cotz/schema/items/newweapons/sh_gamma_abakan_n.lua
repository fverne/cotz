ITEM.name = "AN-94 (Pattern N)"
ITEM.description = "AN-94 (Pattern N), chambered for 5.45x39mm."
ITEM.longdesc = "The AN-94 offers a unique two-shot burst function with an unusually short interval between shots.\nThe Nikonov mechanism fires the second shot in the burst quickly enough to allow it to escape before the recoil of the first shot is felt, thus potentially allowing the two shots to hit extremely close together, for example to aid in piercing body armor.\nThis makes it the weapon of choice when fighting heavily armored enemies."
ITEM.category = "GAMMA Weapons (5.45x39mm)"

ITEM.model = "models/cotz/gamma/world/w_abakan.mdl"

ITEM.price = 28600
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 3.85
ITEM.bulletweight = 0.010666667

ITEM.class = "cw_cotz_gamma_abakan_n"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(8.72041, -240.45916, 0.25629),
	ang = Angle(0, 90, 0),
	fov = 10.439,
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
						["Model"] = "models/cotz/gamma/world/w_abakan.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(13.475, -4.688, -3.65),
						["UniqueID"] = "2954715675",
						["Bone"] = "spine 2",
						["Name"] = "abakan_n",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3562318437",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_abakan_n@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4470241287",
	},
},
}
