ITEM.name = "Serdyukov SR1M Gyurza Custom [Kit #1]"
ITEM.description = "Serdyukov SR1M Gyurza Custom [Kit #1], chambered for 9x21mm."
ITEM.longdesc = "A semi-automatic pistol designed as an analogue of the famous Italian Beretta for the Russian military. However, the constructors decided to make their upcoming creation more powerful and effective in close combat. The result surpassed their greatest expectations, as the newly arrived SR-1 Gyurza was immediately adopted by the Federal Protective Services."
ITEM.category = "GAMMA Weapons (9x21mm)"

ITEM.model = "models/cotz/gamma/world/w_sr1m_gurza_up.mdl"

ITEM.price = 3400
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 1.090
ITEM.bulletweight = 0.010555556

ITEM.class = "cw_cotz_gamma_sr1m_gurza_up"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(1.88221, -352.48162, 0.77909),
	ang = Angle(0, 90, 0),
	fov = 1.615,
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
						["Model"] = "models/cotz/gamma/world/w_sr1m_gurza_up.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-8.609, 5.543, 2.521),
						["UniqueID"] = "3131688189",
						["Bone"] = "pelvis",
						["Name"] = "sr1m_gurza_up",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3469757571",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_sr1m_gurza_up@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4311127777",
	},
},
}
