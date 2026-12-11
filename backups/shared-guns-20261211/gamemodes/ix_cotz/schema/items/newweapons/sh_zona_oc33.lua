ITEM.name = "OTs-33 Pernach"
ITEM.description = "OTs-33 Pernach, chambered for 9x18MM."
ITEM.longdesc = "Developed to replace the Stechkin APS in special paramilitary units, the OTs-33 is a blowback-operated pistol capable of automatic and semi-automatic fire. The Pernach was specifically tasked with resolving the difficulty of controlling recoil in full-auto mode present in the Stechkin APS pistol and simplifying it for combat deployment. It is cheaper to manufacture, more controllable and boasts improved recoil."
ITEM.category = "ZONA Weapons (9x18mm)"

ITEM.model = "models/cotz/zona/oc33/w_oc33.mdl"

ITEM.price = 8500
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 1.15
ITEM.bulletweight = 0.01

ITEM.class = "cw_cotz_zona_oc33"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(2.3049, -204.80002, -1.38639),
	ang = Angle(0, 90, 0),
	fov = 3.492,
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
						["Model"] = "models/cotz/zona/oc33/w_oc33.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-6.131, 6.109, 3.374),
						["UniqueID"] = "5041964291",
						["Bone"] = "pelvis",
						["Name"] = "oc33",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1483394429",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_oc33@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2253985567",
	},
},
}
