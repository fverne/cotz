ITEM.name = "FNP-45 (custom)"
ITEM.description = "FNP-45 (custom), chambered for .45 ACP."
ITEM.longdesc = "The FN FNP pistol is a series of semi-automatic, polymer framed pistols manufactured in Columbia, South Carolina by FNH USA, a division of Fabrique Nationale de Herstal. Debuted in early 2006, the FNP series weapons are hammer fired weapons utilizing a Browning cam system with an external extractor. The trigger module is housed inside the polymer frame as an individual unit connected to the hammer. The magazine release button is held in place by a retention pin which can be removed to allow the button to be reversed."
ITEM.category = "ZONA Weapons (.45 ACP)"

ITEM.model = "models/cotz/zona/fnp45_custom/w_fnp45_custom.mdl"

ITEM.price = 6600
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 0.941
ITEM.bulletweight = 0.02071

ITEM.class = "cw_cotz_zona_fnp45_custom"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(0.4411, -204.72559, -0.11804),
	ang = Angle(0, 90, 0),
	fov = 5.448,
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
						["Model"] = "models/cotz/zona/fnp45_custom/w_fnp45_custom.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-7.035, 4.063, 3.083),
						["UniqueID"] = "4353494880",
						["Bone"] = "pelvis",
						["Name"] = "fnp45_custom",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1735657246",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_fnp45_custom@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3109174652",
	},
},
}
