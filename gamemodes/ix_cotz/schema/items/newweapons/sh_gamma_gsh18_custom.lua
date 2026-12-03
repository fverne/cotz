ITEM.name = "Fort-17 (GSH18 Custom)"
ITEM.description = "Fort-17 (GSH18 Custom), chambered for 9x18mm."
ITEM.longdesc = "In the early 2000s, the Russian military sought a new light, effective and easily concealable sidearm to replace the Makarov. Designed by Gryazev and Shipunow, the outcome was the Gsh-18; a recoil-operated, striker-fired, locked breech pistol and, at the time of production, the lightest pistol in the world. It was immediately adopted by all branches of the Russian military."
ITEM.category = "GAMMA Weapons (9x18mm)"

ITEM.model = "models/cotz/gamma/world/gsh18_custom.mdl"

ITEM.price = 1500
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 0.68
ITEM.bulletweight = 0.010666667

ITEM.class = "cw_cotz_gamma_gsh18_custom"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(1.99971, -253.80751, 0.43348),
	ang = Angle(0, 90, 0),
	fov = 2.192,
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
						["Angles"] = Angle(-16.447, -95.444, -31.473),
						["Model"] = "models/cotz/gamma/world/gsh18_custom.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-8.239, 5.507, 2.339),
						["UniqueID"] = "4150186919",
						["Bone"] = "pelvis",
						["Name"] = "gsh18_custom",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2476358617",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_gsh18_custom@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1026296251",
	},
},
}
