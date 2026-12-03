ITEM.name = "Galil ACE-52 (ACE52)"
ITEM.description = "Galil ACE-52 (ACE52), chambered for 7.62x51mm."
ITEM.longdesc = "Built to meet the needs of the modern battlefield, the ACE-52 is a convenient choice for armies and agents seeking an advanced rifle. Heralded as the ultimate assault weapon, it has been battle-proven under the most adverse and extreme conditions. Although based upon the IMI Galils of old, advanced design and performance mechanisms have transformed the ACE-52 into a more reliable and highly accurate weapon for combat warfare."
ITEM.category = "GAMMA Weapons (7.62x51mm)"

ITEM.model = "models/cotz/gamma/world/w_ace21.mdl"

ITEM.price = 24500
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 3.6
ITEM.bulletweight = 0.025333333

ITEM.class = "cw_cotz_gamma_ace52"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(6.3032, -333.26479, 1.48479),
	ang = Angle(0, 90, 0),
	fov = 8.419,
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
						["Model"] = "models/cotz/gamma/world/w_ace21.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(10.948, -5.774, -2.673),
						["UniqueID"] = "4278198985",
						["Bone"] = "spine 2",
						["Name"] = "ace52",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1794697911",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_ace52@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3033217237",
	},
},
}
