ITEM.name = "FN Five-seveN"
ITEM.description = "FN Five-seveN, chambered for 5.7x28mm."
ITEM.longdesc = "A delayed blowback, semi-automatic pistol designed as a complimentary sidearm for the FN P90 submachine gun as they both share the same 5.7x28mm cartridge. This allows the Five-seveN to provide good penetration against targets protected by body armor while keeping the weapon's weight, dimensions and recoil reasonable."
ITEM.category = "GAMMA Weapons (5.7x28mm)"

ITEM.model = "models/cotz/gamma/world/w_fn57.mdl"

ITEM.price = 17500
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 0.61
ITEM.bulletweight = 0.0045

ITEM.class = "cw_cotz_gamma_fn57"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(2.35292, -241.25641, 0.84682),
	ang = Angle(0, 90, 0),
	fov = 2.515,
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
						["Model"] = "models/cotz/gamma/world/w_fn57.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-8.222, 5.838, 2.077),
						["UniqueID"] = "4967201941",
						["Bone"] = "pelvis",
						["Name"] = "fn57",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1005098219",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_fn57@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2445168265",
	},
},
}
