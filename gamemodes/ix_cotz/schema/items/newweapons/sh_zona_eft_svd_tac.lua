ITEM.name = "SVDS Tactical Sniper Rifle"
ITEM.description = "SVDS Tactical Sniper Rifle, chambered for 7.62x54MMR."
ITEM.longdesc = "The SVDS (Snayperskaya Vintovka Dragunova Skladnaya - \"Dragunov's Sniper Rifle with a foldable stock\") sniper rifle was specially designed for Russian paratroopers and special forces units. Features a tubular metal stock that folds to the right side of the receiver (equipped with a synthetic shoulder pad and a fixed cheek riser) and a synthetic pistol grip. The barrel was also given a heavier profile, the receiver housing was strengthened, the gas cylinder block was improved and a ported, shorter conical flash suppressor was adopted. Chambered in 7.62x54R ammo."
ITEM.category = "ZONA Weapons (7.62x54mmR)"

ITEM.model = "models/cotz/zona/eft_svd_tac/w_eft_svd_tac.mdl"

ITEM.price = 7350
ITEM.width = 5
ITEM.height = 1
ITEM.unloadedweight = 3.91
ITEM.bulletweight = 0.022

ITEM.class = "cw_cotz_zona_eft_svd_tac"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(13.96006, -205.05423, 0.88584),
	ang = Angle(0, 90, 0),
	fov = 11.962,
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
						["Model"] = "models/cotz/zona/eft_svd_tac/w_eft_svd_tac.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(18.605, -3.948, -2.461),
						["UniqueID"] = "3340531947",
						["Bone"] = "spine 2",
						["Name"] = "eft_svd_tac",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2740297877",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_eft_svd_tac@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1836016375",
	},
},
}
