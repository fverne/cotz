ITEM.name = "FNX-45"
ITEM.description = "FNX-45, chambered for .45 ACP."
ITEM.longdesc = "The FNX line of pistols were introduced in 2009 by FNH USA, a US based subsidiary of the Belgian gun company FN Herstal. Originally developed to the requirements of the US Joint Combat Pistol Program, these pistols are manufactured in US and intended for military, law enforcement and civilian use. All FNX handguns are semi-automatic pistols with double/single action trigger and external hammer. Frame of the every FNX pistol is made from impact resistant polymer, with removable backstraps of different sizes. FNX-45 Tactical is a specialised variant of the basic FNX-45, that features extended threaded barrel and raised sights, to be used with detachable sound suppressor."
ITEM.category = "ZONA Weapons (.45 ACP)"

ITEM.model = "models/cotz/zona/fnx45/w_fnx45.mdl"

ITEM.price = 6600
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 1.3
ITEM.bulletweight = 0.02071

ITEM.class = "cw_cotz_zona_fnx45"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(-2.00019, -205.21882, -1.70476),
	ang = Angle(0, 90, 0),
	fov = 3.228,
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
						["Model"] = "models/cotz/zona/fnx45/w_fnx45.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-5.98, 2.098, 5.019),
						["UniqueID"] = "1733033521",
						["Bone"] = "pelvis",
						["Name"] = "fnx45",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4347729487",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_fnx45@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3447639085",
	},
},
}
