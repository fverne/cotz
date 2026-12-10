ITEM.name = "OTs-03A SVU-A"
ITEM.description = "OTs-03A SVU-A, chambered for 7.62x54MMR."
ITEM.longdesc = "The SVU-A is a variant of the SVU rifle capable of automatic fire, designed on a request from the Russian Interior Ministry. Although the weapon is generally not suited for close-combat situations, the automatic fire has proven itself to be a reliable emergency solution for exposed marksmen. This particular model of SVU-A used to belong to Max, the legendary guardian of Freedom."
ITEM.category = "ZONA Weapons (7.62x54mmR)"

ITEM.model = "models/cotz/zona/svu_nimble/w_svu_nimble.mdl"

ITEM.price = 44000
ITEM.width = 6
ITEM.height = 1
ITEM.unloadedweight = 3.83
ITEM.bulletweight = 0.022

ITEM.class = "cw_cotz_zona_svu_nimble"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(-1.10425, -205.53514, 0.6239),
	ang = Angle(0, 90, 0),
	fov = 10.756,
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
						["Model"] = "models/cotz/zona/svu_nimble/w_svu_nimble.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(3.658, -3.668, -4.392),
						["UniqueID"] = "1391571775",
						["Bone"] = "spine 2",
						["Name"] = "svu_nimble",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "5218261825",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_svu_nimble@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3902712099",
	},
},
}
