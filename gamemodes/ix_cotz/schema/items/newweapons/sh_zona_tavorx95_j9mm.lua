ITEM.name = "X95 9mm"
ITEM.description = "X95 9mm, chambered for 9x19MM."
ITEM.longdesc = "The Tavor X95 9mm variant is a highly versatile submachine gun adaptation of the standard X95 platform, chambered in 9x19mm for enhanced control and reduced recoil in close-quarters engagements. Retaining the compact, bullpup configuration, it offers superior maneuverability and minimal muzzle rise, making it ideal for tactical operations in confined spaces. This variant features a quick-change barrel system, ambidextrous controls, and compatibility with high-capacity magazines, ensuring streamlined logistics and adaptability in the field. Lightweight yet rugged, it is a top choice for law enforcement and special operations needing reliable performance with a pistol-caliber round."
ITEM.category = "ZONA Weapons (9x19mm)"

ITEM.model = "models/cotz/zona/tavorx95_j9mm/w_tavorx95_j9mm.mdl"

ITEM.price = 17500
ITEM.width = 3
ITEM.height = 2
ITEM.unloadedweight = 3.3
ITEM.bulletweight = 0.012

ITEM.class = "cw_cotz_zona_tavorx95_j9mm"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(2.98478, -204.87974, 0.12751),
	ang = Angle(0, 90, 0),
	fov = 7.329,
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
						["Model"] = "models/cotz/zona/tavorx95_j9mm/w_tavorx95_j9mm.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(7.691, -4.264, -3.592),
						["UniqueID"] = "4720712934",
						["Bone"] = "spine 2",
						["Name"] = "tavorx95_j9mm",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1838789784",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_tavorx95_j9mm@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2737532666",
	},
},
}
