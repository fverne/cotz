ITEM.name = "HK PSG1-A2"
ITEM.description = "HK PSG1-A2, chambered for 7.62x51MM."
ITEM.longdesc = "The PSG1 (Prazisionsschutzengewehr) is a semi-automatic sniper rifle designed and produced by the German company Heckler and Koch. It was developed as a high-accuracy, large-magazine capacity, semi-automatic rifle for law enforcement and military use. This model comes with picatinny rails for mounting various optics and devices."
ITEM.category = "ZONA Weapons (7.62x51mm)"

ITEM.model = "models/cotz/zona/psg1/w_psg1.mdl"

ITEM.price = 42000
ITEM.width = 5
ITEM.height = 1
ITEM.unloadedweight = 4.95
ITEM.bulletweight = 0.02533

ITEM.class = "cw_cotz_zona_psg1"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(21.81436, -204.67916, -0.03321),
	ang = Angle(0, 90, 0),
	fov = 15.969,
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
						["Angles"] = Angle(6.327, -179.251, -178.795),
						["Model"] = "models/cotz/zona/psg1/w_psg1.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(26.516, -4.239, -2.501),
						["UniqueID"] = "4430747906",
						["Bone"] = "spine 2",
						["Name"] = "psg1",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1541489020",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_psg1@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2982347550",
	},
},
}
