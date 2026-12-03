ITEM.name = "Saiga-12 \"Nerd\" (SAIGA12S Mk 1)"
ITEM.description = "Saiga-12 \"Nerd\" (SAIGA12S Mk 1), chambered for 12 Gauge."
ITEM.longdesc = "A 12-gauge combat shotgun recognizable by its Kalashnikov design, intended for engaging targets at short range or in confined spaces. Known for its effectiveness and lethality, it has replaced the Armsel Protecta for Russian riot control and infantry combat. The \"Nerd\" was modified specifically for scientific personnel within the Zone and is often the envy of experienced Stalkers."
ITEM.category = "GAMMA Weapons (12 Gauge)"

ITEM.model = "models/cotz/gamma/world/w_saiga12s_m1.mdl"

ITEM.price = 20600
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 3.81
ITEM.bulletweight = 0.045

ITEM.class = "cw_cotz_gamma_saiga12s_m1"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(5.87584, -213.81172, -1.43255),
	ang = Angle(0, 90, 0),
	fov = 10.395,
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
						["Model"] = "models/cotz/gamma/world/w_saiga12s_m1.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(10.836, -4.938, -5.638),
						["UniqueID"] = "3323193283",
						["Bone"] = "spine 2",
						["Name"] = "saiga12s_m1",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2715627453",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_saiga12s_m1@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1808201183",
	},
},
}
