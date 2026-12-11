ITEM.name = "TOZ-194 (TRAPPER)"
ITEM.description = "TOZ-194 (TRAPPER), chambered for 12 Gauge."
ITEM.longdesc = "The TOZ-194 is a 12 Gauge, pump action shotgun manufactured by the Tula Arms Plant. Designed during the last years of the Soviet Union, the manufacture of this firearm has started after its collapse, and since then it has gained a certain popularity within civilian shooters in Russia and in Europe and is reported to be in use with some Russian Security forces."
ITEM.category = "ZONA Weapons (12 Gauge)"

ITEM.model = "models/cotz/zona/wincheaster1300_trapper/w_wincheaster1300_trapper.mdl"

ITEM.price = 8000
ITEM.width = 4
ITEM.height = 1
ITEM.unloadedweight = 2.9
ITEM.bulletweight = 0.045

ITEM.class = "cw_cotz_zona_wincheaster1300_trapper"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(13.31465, -204.99999, 0.1044),
	ang = Angle(0, 90, 0),
	fov = 9.084,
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
						["Model"] = "models/cotz/zona/wincheaster1300_trapper/w_wincheaster1300_trapper.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(18.051, -4.026, -3.308),
						["UniqueID"] = "5132313415",
						["Bone"] = "spine 2",
						["Name"] = "wincheaster1300_trapper",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1443900217",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_wincheaster1300_trapper@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2276850011",
	},
},
}
