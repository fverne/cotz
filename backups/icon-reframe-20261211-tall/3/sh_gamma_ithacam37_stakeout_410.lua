ITEM.name = "Ithaca M37 Stakeout"
ITEM.description = "Ithaca M37 Stakeout, chambered for 20-gauge buckshot."
ITEM.longdesc = "A cut-down Ithaca with a pistol grip, its tube shortened to fit a narrower 20-gauge shell."
ITEM.category = "GAMMA Weapons (20 Gauge)"

ITEM.model = "models/cotz/gamma/world/w_ithacam37_stakeout_20x70.mdl"

ITEM.price = 13500
ITEM.width = 6
ITEM.height = 2
ITEM.unloadedweight = 2.26
ITEM.bulletweight = 0.031

ITEM.class = "cw_cotz_gamma_ithacam37_stakeout_20x70"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(10.56387, -244.32067, 1.02039),
	ang = Angle(0, 90, 0),
	fov = 11.156,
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
						["Model"] = "models/cotz/gamma/world/w_ithacam37_stakeout_20x70.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(15.234, -5.722, -2.665),
						["UniqueID"] = "2042403341",
						["Bone"] = "spine 2",
						["Name"] = "ithacam37_stakeout_20x70",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4524962419",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_ithacam37_stakeout_20x70@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3222253585",
	},
},
}
