ITEM.name = "Ithaca M37 \"Stakeout\""
ITEM.description = "Ithaca M37 \"Stakeout\", chambered for 12 Gauge."
ITEM.longdesc = "The Stakeout is an 'official' shortened variant of the Ithaca M37, using a pistol grip stock and the barrel being shortened to 330mm. Made for civilians, most would use it for illegal conceal carry in the USA. In The Zone, it's perfect as an alternative to a \"shotgun pistol\" if neither of the Sawn-Off TOZ were good enough for them."
ITEM.category = "ZONA Weapons (12 Gauge)"

ITEM.model = "models/cotz/zona/ithacam37_stakeout/w_ithacam37_stakeout.mdl"

ITEM.price = 10200
ITEM.width = 6
ITEM.height = 2
ITEM.unloadedweight = 2.6
ITEM.bulletweight = 0.045

ITEM.class = "cw_cotz_zona_ithacam37_stakeout"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(5.44969, -204.71774, -1.08758),
	ang = Angle(0, 90, 0),
	fov = 13.370,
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
						["Model"] = "models/cotz/zona/ithacam37_stakeout/w_ithacam37_stakeout.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(10.369, -4.434, -5.353),
						["UniqueID"] = "2198294764",
						["Bone"] = "spine 2",
						["Name"] = "ithacam37_stakeout",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3874670738",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_ithacam37_stakeout@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "5248416496",
	},
},
}
