ITEM.name = "AWSM"
ITEM.description = "AWSM, chambered for .338 Lapua."
ITEM.longdesc = "The L115, also known as the Artic Warfare Magnum is one of the most desirable sniper rifles in the Zone.\nIt fires the .338 Lapua bullet, boasting immense damage against even the most armored targets and effective ranges of up to 1500 meters."
ITEM.category = "GAMMA Weapons (.338 Lapua)"

ITEM.model = "models/cotz/gamma/world/w_l96a1m.mdl"

ITEM.price = 65000
ITEM.width = 6
ITEM.height = 2
ITEM.unloadedweight = 7.2
ITEM.bulletweight = 0.017

ITEM.class = "cw_cotz_gamma_l96a1m"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(10.3536, -198.85518, 3.59775),
	ang = Angle(0, 90, 0),
	fov = 14.152,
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
						["Model"] = "models/cotz/gamma/world/w_l96a1m.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(14.728, -4.512, -0.151),
						["UniqueID"] = "2863629062",
						["Bone"] = "spine 2",
						["Name"] = "l96a1m",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3200945016",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_l96a1m@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4577843482",
	},
},
}
