ITEM.name = "Beretta 92FS INOX"
ITEM.description = "Beretta 92FS INOX, chambered for 9x19MM."
ITEM.longdesc = "The 92FS is the latest evolution of the Beretta 92, an Italian semi-automatic 9x19 pistol made by Fabbrica d'Armi Pietro Beretta in 1975. One of its most important designs is the fact there's no feed ramp, it has massive iron sights for its time and it uses double-stacked magazines, which in its case it's 15 rounds each magazine. Used by many countries, be it for Military, Police or even Civilian use, this will be one of the most reliable, high-capacity 9x19 pistols you will ever see and use in The Zone. The Inox variant features a stainless steel construction instead of a blued carbon steel construction, it also has painted red dots on the ironsights."
ITEM.category = "ZONA Weapons (9x19mm)"

ITEM.model = "models/cotz/zona/beretta_alt/w_beretta_alt.mdl"

ITEM.price = 4800
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 0.95
ITEM.bulletweight = 0.012

ITEM.class = "cw_cotz_zona_beretta_alt"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(2.11966, -204.57567, -0.13369),
	ang = Angle(0, 90, 0),
	fov = 3.345,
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
						["Model"] = "models/cotz/zona/beretta_alt/w_beretta_alt.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-7.007, 5.661, 2.547),
						["UniqueID"] = "4874793637",
						["Bone"] = "pelvis",
						["Name"] = "beretta_alt",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1181391579",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_beretta_alt@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2554095801",
	},
},
}
