ITEM.name = "Baikal MP18"
ITEM.description = "Baikal MP18, chambered for 7.62x54MMR."
ITEM.longdesc = "MP-18 is the legendary Soviet single-barreled rifle. This gun behaves perfectly in all weather conditions, no breakdowns or failures have ever been identified."
ITEM.category = "ZONA Weapons (7.62x54mmR)"

ITEM.model = "models/cotz/zona/mp18/w_mp18.mdl"

ITEM.price = 9000
ITEM.width = 5
ITEM.height = 1
ITEM.unloadedweight = 2.7
ITEM.bulletweight = 0.022

ITEM.class = "cw_cotz_zona_mp18"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(13.45211, -207.72608, -5.18539),
	ang = Angle(0, 90, 0),
	fov = 14.025,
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
						["Model"] = "models/cotz/zona/mp18/w_mp18.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(18.742, -1.402, -8.606),
						["UniqueID"] = "1561088013",
						["Bone"] = "spine 2",
						["Name"] = "mp18",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4444244083",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_mp18@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3602872849",
	},
},
}
