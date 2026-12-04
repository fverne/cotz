ITEM.name = "Karabiner 98k (.357 Magnum)"
ITEM.description = "A bolt-action Karabiner 98k converted to .357 Magnum."
ITEM.longdesc = "The conversion retains the Mauser bolt and the fixed magazine. The shorter cartridges feed from a five-round internal box loaded through the open action."
ITEM.category = "GAMMA Weapons (.357 Magnum)"

ITEM.model = "models/cotz/gamma/world/w_k98.mdl"

ITEM.price = 21000
ITEM.width = 6
ITEM.height = 1
ITEM.unloadedweight = 3.7
ITEM.bulletweight = 0.016153846

ITEM.class = "cw_w9422357"
ITEM.weaponCategory = "primary"
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true
ITEM.limitStoredAmmo = true

ITEM.iconCam = {
	pos = Vector(15.33978, -261.83729, 0.47785),
	ang = Angle(0, 90, 0),
	fov = 12.977,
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
							["Model"] = "models/cotz/gamma/world/w_k98.mdl",
							["ClassName"] = "model",
							["Position"] = Vector(20.033, -5.038, -2.691),
							["UniqueID"] = "4732707987",
							["Bone"] = "spine 2",
							["Name"] = "k98",
						},
					},
				},
				["self"] = {
					["AffectChildrenOnly"] = true,
					["ClassName"] = "event",
					["UniqueID"] = "1843571949",
					["Event"] = "weapon_class",
					["Invert"] = false,
					["Name"] = "weapon class find simple\"@@1\"",
					["Arguments"] = "cw_w9422357@@0",
				},
			},
		},
		["self"] = {
			["ClassName"] = "group",
			["UniqueID"] = "2680452751",
		},
	},
}
