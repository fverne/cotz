ITEM.name = "Colt M45"
ITEM.description = "Colt M45, chambered for .45 ACP."
ITEM.longdesc = "A modern variant of the M1911, this is the standard-issue side arm for the Force Recon Element of the United States Marine Corps' Marine Expeditionary Units since 1985. This idea of a better 1911 came in the late 1980s, from the USMC Colonel, Robert Young. It is pretty much an M1911A1 assembled by many manufacturers, since it has the slide from Springfield Armory, Mag Extract & Release from Wilson Combat and everything else from Nowlin Manufacturing. The results, while sounding like \"Frankenstein Monster\" of a description, actually does make a pretty pistol that is better than the 1911. The Mercenaries favour it much so for the fact it's heavily customizable, the betterments are just bonuses."
ITEM.category = "ZONA Weapons (.45 ACP)"

ITEM.model = "models/cotz/zona/colt1911_modern/w_colt1911_modern.mdl"

ITEM.price = 6600
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 1.1
ITEM.bulletweight = 0.02071

ITEM.class = "cw_cotz_zona_colt1911_modern"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(0.48383, -204.76102, -0.65759),
	ang = Angle(0, 90, 0),
	fov = 4.270,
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
						["Model"] = "models/cotz/zona/colt1911_modern/w_colt1911_modern.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-6.713, 4.225, 3.487),
						["UniqueID"] = "4929424772",
						["Bone"] = "pelvis",
						["Name"] = "colt1911_modern",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1101530618",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_colt1911_modern@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2348695448",
	},
},
}
