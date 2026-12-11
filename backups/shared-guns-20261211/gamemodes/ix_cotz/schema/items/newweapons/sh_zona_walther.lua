ITEM.name = "Walther P99"
ITEM.description = "Walther P99, chambered for 9x19MM."
ITEM.longdesc = "Ergonomics being a key focus in its design, the Walther P99 is a recoil-operated pistol with a fibreglass polymer frame. Developed for law enforcement and the civilian shooting market, it's employed by police units in a number of countries."
ITEM.category = "ZONA Weapons (9x19mm)"

ITEM.model = "models/cotz/zona/walther/w_walther.mdl"

ITEM.price = 3600
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 0.694
ITEM.bulletweight = 0.012

ITEM.class = "cw_cotz_zona_walther"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(0.68631, -204.73005, 0.02855),
	ang = Angle(0, 90, 0),
	fov = 4.374,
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
						["Model"] = "models/cotz/zona/walther/w_walther.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-7.089, 4.25, 2.873),
						["UniqueID"] = "3820564477",
						["Bone"] = "pelvis",
						["Name"] = "walther",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2143283075",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_walther@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1306926561",
	},
},
}
