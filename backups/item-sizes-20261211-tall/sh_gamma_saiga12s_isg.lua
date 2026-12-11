ITEM.name = "KS-12"
ITEM.description = "KS-12, chambered for 12 Gauge."
ITEM.longdesc = "A semi-automatic shotgun made in the U.S.A. but based on Russia's popular line of Saiga hunting shotguns. The long stroke gas system of the legendary AK-47 is carried over to the KS-12 and provides reliable operation under extreme environmental conditions. This model includes a trigger mechanism which allows for two-round bursts."
ITEM.category = "GAMMA Weapons (12 Gauge)"

ITEM.model = "models/cotz/gamma/world/w_saiga12s_isg.mdl"

ITEM.price = 20600
ITEM.width = 6
ITEM.height = 1
ITEM.unloadedweight = 3.200
ITEM.bulletweight = 0.045

ITEM.class = "cw_cotz_gamma_saiga12s_isg"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(5.29266, -214.45663, -0.12579),
	ang = Angle(0, 90, 0),
	fov = 17.809,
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
						["Model"] = "models/cotz/gamma/world/w_saiga12s_isg.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(10.115, -5.248, -4.397),
						["UniqueID"] = "4925879059",
						["Bone"] = "spine 2",
						["Name"] = "saiga12s_isg",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1104550765",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_saiga12s_isg@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2347755791",
	},
},
}
