ITEM.name = "Kalashnikov USA Saiga-12 ISG"
ITEM.description = "Kalashnikov USA Saiga-12 ISG, chambered for 12 Gauge."
ITEM.longdesc = "A semi-automatic shotgun made in the U.S.A. but based on Russia's popular line of Saiga hunting shotguns. The long stroke gas system of the legendary AK-47 is carried over to the KS-12 and provides reliable operation under extreme environmental conditions. This model includes a trigger mechanism which allows for two-round bursts."
ITEM.category = "ZONA Weapons (12 Gauge)"

ITEM.model = "models/cotz/zona/saiga12s_isg/w_saiga12s_isg.mdl"

ITEM.price = 20600
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 3.2
ITEM.bulletweight = 0.045

ITEM.class = "cw_cotz_zona_saiga12s_isg"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(12.01632, -205.44658, -1.73839),
	ang = Angle(0, 90, 0),
	fov = 9.513,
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
						["Model"] = "models/cotz/zona/saiga12s_isg/w_saiga12s_isg.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(16.959, -3.632, -5.292),
						["UniqueID"] = "2842513499",
						["Bone"] = "spine 2",
						["Name"] = "saiga12s_isg",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3179595813",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_saiga12s_isg@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4615993927",
	},
},
}
