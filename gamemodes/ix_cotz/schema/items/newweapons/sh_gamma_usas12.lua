ITEM.name = "RAPTR (USAS-12)"
ITEM.description = "RAPTR (USAS-12), chambered for .410 buckshot."
ITEM.longdesc = "A gas-operated, selective fire, automatic shotgun designed to provide sustained firepower in close-combat scenarios. Although semi-automatic shotguns are common in military and law enforcement use, automatic shotguns are a niche market. Within that niche market, the USAS-12 is one of the most common and successful models available."
ITEM.category = "GAMMA Weapons (.410 Bore)"

ITEM.model = "models/cotz/gamma/world/w_raptr.mdl"

ITEM.price = 28400
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 4.3
ITEM.bulletweight = 0.015

ITEM.previousAmmo = "20x70MM"
ITEM.class = "cw_cotz_gamma_usas12"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(5.0407, -329.39806, 2.65628),
	ang = Angle(0, 90, 0),
	fov = 7.509,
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
						["Model"] = "models/cotz/gamma/world/w_raptr.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(9.566, -5.966, -1.644),
						["UniqueID"] = "4324068248",
						["Bone"] = "spine 2",
						["Name"] = "usas12",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1706361830",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_usas12@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3088007556",
	},
},
}
