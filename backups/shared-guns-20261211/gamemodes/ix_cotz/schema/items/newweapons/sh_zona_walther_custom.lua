ITEM.name = "Walther P99 (custom)"
ITEM.description = "Walther P99 (custom), chambered for 9x19MM."
ITEM.longdesc = "Ergonomics being a key focus in its design, the Walther P99 is a recoil-operated pistol with a fibreglass polymer frame. Developed for law enforcement and the civilian shooting market, it's employed by police units in a number of countries."
ITEM.category = "ZONA Weapons (9x19mm)"

ITEM.model = "models/cotz/zona/walther_custom/w_walther_custom.mdl"

ITEM.price = 3600
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 0.694
ITEM.bulletweight = 0.012

ITEM.class = "cw_cotz_zona_walther_custom"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(0.66972, -204.73001, 0.00739),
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
						["Model"] = "models/cotz/zona/walther_custom/w_walther_custom.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-7.079, 4.24, 2.896),
						["UniqueID"] = "2963320592",
						["Bone"] = "pelvis",
						["Name"] = "walther_custom",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3571017582",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_walther_custom@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4478180620",
	},
},
}
