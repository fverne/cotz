ITEM.name = "Gsh-18 (custom)"
ITEM.description = "Gsh-18 (custom), chambered for 9x19MM."
ITEM.longdesc = "The GSh-18 is a 9x19mm semi-automatic pistol developed in the early 1990s at the KBP Instrument Design Bureau in Tula. The pistol's name is derived from its designers - Gryazev and Shipunow, and the number 18 denotes the magazine capacity. The GSh-18 is a recoil-operated, locked breech pistol. The weapon has an unusual cam-rotated barrel with 10 locking lugs. The GSh-18 is striker fired and features a pre-set trigger that pre-cocks the pistol when the slide recoils after firing a shot, the striker firing pin is then fully cocked by pulling the trigger back to the rear. With the 7N21 and 7N31 armour-piercing bullets, it can pierce 8mm of steel at 20 metres."
ITEM.category = "ZONA Weapons (9x19mm)"

ITEM.model = "models/cotz/zona/gsh18_custom/w_gsh18_custom.mdl"

ITEM.price = 3400
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 0.58
ITEM.bulletweight = 0.012

ITEM.class = "cw_cotz_zona_gsh18_custom"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(2.48032, -204.79803, -0.16201),
	ang = Angle(0, 90, 0),
	fov = 2.980,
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
						["Model"] = "models/cotz/zona/gsh18_custom/w_gsh18_custom.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-6.775, 5.943, 2.331),
						["UniqueID"] = "2008117487",
						["Bone"] = "pelvis",
						["Name"] = "gsh18_custom",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4492667025",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_gsh18_custom@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3252574963",
	},
},
}
