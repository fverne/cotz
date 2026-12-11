ITEM.name = "ShAK-12 tactical (LEWD)"
ITEM.description = "ShAK-12 tactical (LEWD), chambered for 12.7x55mm."
ITEM.longdesc = "The ShAK-12, (Russian: ШАК-12) originally under the name ASh-12.7 (АШ-12.7, which stands for \"Автомат штурмовой 12.7мм\" or \"automatic assault 12.7mm\") battle rifle is a dedicated CQB/Urban Operations weapon, developed by TsKIB SOO (\"Central Design and Research Bureau of Sporting and Hunting Arms\"), a subsidiary of the KBP Instrument Design Bureau of Tula, Russia.\nThe weapon was designed with extreme short-range stopping power in mind for urban combat. The ShAK-12 features a bullpup layout, with a stamped steel receiver and a polymer housing/stock. Firing controls include two separate levers; a fire mode selector (Semi/Auto) at the rear and an ambidextrous safety (Safe/Fire) above the pistol grip.\nThere are several configurations of the basic rifle. This tactical version features a \"flat top\" configuration with a Picatinny rail running on top of the receiver, and an AN/PEQ-15 (ATPIAL) in battle grey with a green laser."
ITEM.category = "ZONA Weapons (12.7x55mm)"

ITEM.model = "models/cotz/zona/ash_tactical/w_ash_tactical.mdl"

ITEM.price = 48000
ITEM.width = 5
ITEM.height = 1
ITEM.unloadedweight = 4.5
ITEM.bulletweight = 0.075

ITEM.class = "cw_cotz_zona_ash_tactical"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(1.83082, -204.76133, -2.44674),
	ang = Angle(0, 90, 0),
	fov = 8.904,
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
						["Model"] = "models/cotz/zona/ash_tactical/w_ash_tactical.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(6.922, -4.464, -7.104),
						["UniqueID"] = "3175416416",
						["Bone"] = "spine 2",
						["Name"] = "ash_tactical",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2838235678",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_ash_tactical@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2006571132",
	},
},
}
