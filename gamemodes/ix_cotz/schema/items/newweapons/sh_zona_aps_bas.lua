ITEM.name = "APS"
ITEM.description = "APS, chambered for 9x18MM."
ITEM.longdesc = "The Stechkin APS is a Russian selective fire machine pistol, bearing the name of its designer Igor Stechkin. The Stechkin automatic pistol was originally chambered for 7.62x25mm Tokarev but was changed to the 9x18mm calibre used in the new Makarov pistol, as it became clear that this cartridge was set to become the new service ammunition for handguns in the Soviet Army. In 1951, both the Makarov and Stechkin were introduced into the Soviet military arsenal, replacing the ageing TT-33."
ITEM.category = "ZONA Weapons (9x18mm)"

ITEM.model = "models/cotz/zona/aps_bas/w_aps_bas.mdl"

ITEM.price = 7500
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 1.02
ITEM.bulletweight = 0.01

ITEM.class = "cw_cotz_zona_aps_bas"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(1.01332, -204.96807, -0.39916),
	ang = Angle(0, 90, 0),
	fov = 2.662,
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
						["Model"] = "models/cotz/zona/aps_bas/w_aps_bas.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-6.631, 4.604, 2.982),
						["UniqueID"] = "1383908499",
						["Bone"] = "pelvis",
						["Name"] = "aps_bas",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "5208624365",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_aps_bas@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3897529999",
	},
},
}
