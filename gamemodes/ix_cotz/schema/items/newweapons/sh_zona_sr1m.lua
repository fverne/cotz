ITEM.name = "9x21 Serdyukov SR1MP Gyurza"
ITEM.description = "9x21 Serdyukov SR1MP Gyurza, chambered for 9x21MM."
ITEM.longdesc = "A semi-automatic pistol designed as an analogue of the famous Italian Beretta for the Russian military. However, the constructors decided to make their upcoming creation more powerful and effective in close combat. The result surpassed their greatest expectations, as the newly arrived SR-1 Gyurza was immediately adopted by the Federal Protective Services."
ITEM.category = "ZONA Weapons (9x21mm)"

ITEM.model = "models/cotz/zona/sr1m/w_sr1m.mdl"

ITEM.price = 3400
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 0.895
ITEM.bulletweight = 0.01714

ITEM.class = "cw_cotz_zona_sr1m"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(0.75109, -205.06764, -0.33829),
	ang = Angle(0, 90, 0),
	fov = 2.549,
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
						["Model"] = "models/cotz/zona/sr1m/w_sr1m.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-6.603, 4.318, 2.982),
						["UniqueID"] = "2192090048",
						["Bone"] = "pelvis",
						["Name"] = "sr1m",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3872484286",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_sr1m@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "5250464220",
	},
},
}
