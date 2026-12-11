ITEM.name = "Walther P99 (P99)"
ITEM.description = "Walther P99 (P99), chambered for 9x19MM."
ITEM.longdesc = "Ergonomics being a key focus in its design, the Walther P99 is a recoil-operated pistol with a fibreglass polymer frame. Developed for law enforcement and the civilian shooting market, it's employed by police units in a number of countries."
ITEM.category = "ZONA Weapons (9x19mm)"

ITEM.model = "models/cotz/zona/walther_p99/w_walther_p99.mdl"

ITEM.price = 3600
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 0.694
ITEM.bulletweight = 0.012

ITEM.class = "cw_cotz_zona_walther_p99"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(1.19491, -205.02915, -0.40318),
	ang = Angle(0, 90, 0),
	fov = 2.282,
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
						["Model"] = "models/cotz/zona/walther_p99/w_walther_p99.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-6.562, 4.756, 2.889),
						["UniqueID"] = "3384685218",
						["Bone"] = "pelvis",
						["Name"] = "walther_p99",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2645744348",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_walther_p99@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1880172734",
	},
},
}
