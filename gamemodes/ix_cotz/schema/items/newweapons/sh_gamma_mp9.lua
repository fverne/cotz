ITEM.name = "Brugger & Thomet MP9"
ITEM.description = "Brugger & Thomet MP9, chambered for 9x19mm."
ITEM.longdesc = "The Machine Pistol 9 is a Swiss-made submachinegun from the early 2000s, it is light and compact.\nIt features a drop, trigger and ambidextrious safety switch alongside a rapid automatic action."
ITEM.category = "GAMMA Weapons (9x19mm)"

ITEM.model = "models/cotz/gamma/world/w_mp9.mdl"

ITEM.price = 11100
ITEM.width = 2
ITEM.height = 2
ITEM.unloadedweight = 2.1
ITEM.bulletweight = 0.012

ITEM.class = "cw_cotz_gamma_mp9"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(-3.16198, -244.9223, -0.30752),
	ang = Angle(0, 90, 0),
	fov = 6.102,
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
						["Model"] = "models/cotz/gamma/world/w_mp9.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(1.733, -5.326, -5.51),
						["UniqueID"] = "2036202347",
						["Bone"] = "spine 2",
						["Name"] = "mp9",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4522709781",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_mp9@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3274756471",
	},
},
}
