ITEM.name = "9x21 Serdyukov SR1MP Gyurza (SR1UPGR1)"
ITEM.description = "9x21 Serdyukov SR1MP Gyurza (SR1UPGR1), chambered for 9x21MM."
ITEM.longdesc = "A semi-automatic pistol designed as an analogue of the famous Italian Beretta for the Russian military. However, the constructors decided to make their upcoming creation more powerful and effective in close combat. The result surpassed their greatest expectations, as the newly arrived SR-1 Gyurza was immediately adopted by Federal Protective Services. Includes a threaded barrel and laser designator."
ITEM.category = "ZONA Weapons (9x21mm)"

ITEM.model = "models/cotz/zona/sr1m_sr1upgr1/w_sr1m_sr1upgr1.mdl"

ITEM.price = 3400
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 0.995
ITEM.bulletweight = 0.01714

ITEM.class = "cw_cotz_zona_sr1m_sr1upgr1"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(-2.26772, -205.07441, -0.3334),
	ang = Angle(0, 90, 0),
	fov = 4.209,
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
						["Angles"] = Angle(-21.647, -95.327, -30.627),
						["Model"] = "models/cotz/zona/sr1m_sr1upgr1/w_sr1m_sr1upgr1.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-6.86, 1.521, 4.089),
						["UniqueID"] = "2692023505",
						["Bone"] = "pelvis",
						["Name"] = "sr1m_sr1upgr1",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3296464047",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_sr1m_sr1upgr1@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4733916877",
	},
},
}
