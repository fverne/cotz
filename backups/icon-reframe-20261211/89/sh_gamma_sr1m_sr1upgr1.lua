ITEM.name = "Serdyukov SR1M Gyurza Custom"
ITEM.description = "Serdyukov SR1M Gyurza Custom, chambered for 9x21mm."
ITEM.longdesc = "A semi-automatic pistol designed as an analogue of the famous Italian Beretta for the Russian military. However, the constructors decided to make their upcoming creation more powerful and effective in close combat. The result surpassed their greatest expectations, as the newly arrived SR-1 Gyurza was immediately adopted by Federal Protective Services. Includes a threaded barrel and laser designator."
ITEM.category = "GAMMA Weapons (9x21mm)"

ITEM.model = "models/cotz/gamma/world/w_sr1m_sr1upgr1.mdl"

ITEM.price = 3400
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 0.995
ITEM.bulletweight = 0.010555556

ITEM.class = "cw_cotz_gamma_sr1m_sr1upgr1"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(1.92381, -352.48074, 0.69265),
	ang = Angle(0, 90, 0),
	fov = 2.444,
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
						["Angles"] = Angle(-21.645, -95.326, -30.628),
						["Model"] = "models/cotz/gamma/world/w_sr1m_sr1upgr1.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-8.56, 5.604, 2.575),
						["UniqueID"] = "1475668956",
						["Bone"] = "pelvis",
						["Name"] = "sr1m_sr1upgr1",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "5032911778",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_sr1m_sr1upgr1@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3786006976",
	},
},
}
