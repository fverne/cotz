ITEM.name = "Saiga-12"
ITEM.description = "Saiga-12, chambered for 12 Gauge."
ITEM.longdesc = "A 12-gauge combat shotgun recognizable by its Kalashnikov design, intended for engaging targets at short range or in confined spaces. Known for its effectiveness and lethality, it has replaced the Armsel Protecta for Russian riot control and infantry combat."
ITEM.category = "GAMMA Weapons (Extra Ports)"

ITEM.model = "models/cotz/gamma/world/saiga12s.mdl"

ITEM.price = 20600
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 3.6
ITEM.bulletweight = 0.031

ITEM.class = "cw_cotz_gamma_saiga12s"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(5.76017, -204.35277, -1.44526),
	ang = Angle(0, 90, 0),
	fov = 10.879,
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
						["Angles"] = Angle(4.247, -179.51, -179.139),
						["Model"] = "models/cotz/gamma/world/saiga12s.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(10.679, -4.848, -5.405),
						["UniqueID"] = "3727227118",
						["Bone"] = "spine 2",
						["Name"] = "saiga12s",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2320507024",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_saiga12s@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1417011954",
	},
},
}
