ITEM.name = "Saiga-12 \"Merc\""
ITEM.description = "Saiga-12 \"Merc\", chambered for 12 Gauge."
ITEM.longdesc = "A 12-gauge combat shotgun recognizable by its Kalashnikov design, intended for engaging targets at short range or in confined spaces. Known for its effectiveness and lethality, it has replaced the Armsel Protecta for Russian riot control and infantry combat. This model includes a compensator and was made and extensively modified on request for an unknown member of the mercenaries. The workmanship is absolutely exceptional."
ITEM.category = "GAMMA Weapons (12 Gauge)"

ITEM.model = "models/cotz/gamma/world/w_saiga12s_m2.mdl"

ITEM.price = 20600
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 3.96
ITEM.bulletweight = 0.045

ITEM.class = "cw_cotz_gamma_saiga12s_m2"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(5.85624, -208.2147, -1.48431),
	ang = Angle(0, 90, 0),
	fov = 10.673,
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
						["Model"] = "models/cotz/gamma/world/w_saiga12s_m2.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(10.822, -4.908, -5.692),
						["UniqueID"] = "4146843998",
						["Bone"] = "spine 2",
						["Name"] = "saiga12s_m2",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2470791456",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_saiga12s_m2@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1029634882",
	},
},
}
