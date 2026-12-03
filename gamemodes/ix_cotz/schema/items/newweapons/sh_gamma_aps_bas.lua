ITEM.name = "APS Stechkin (BAS)"
ITEM.description = "APS Stechkin (BAS), chambered for 9x18mm."
ITEM.longdesc = "The Stechkin APS is a Russian selective fire machine pistol, bearing the name of its designer Igor Stechkin. Originally chambered for 7.62x25mm Tokarev, the pistol was changed to use 9x18mm as it became clear that this cartridge was set to become the new service ammunition for handguns in the Soviet Army. In 1951, the Stechkin was introduced into the Soviet military arsenal, replacing the aging TT-33."
ITEM.category = "GAMMA Weapons (9x18mm)"

ITEM.model = "models/cotz/gamma/world/w_aps_bas.mdl"

ITEM.price = 7500
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 1.02
ITEM.bulletweight = 0.010666667

ITEM.class = "cw_cotz_gamma_aps_bas"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(1.95255, -252.82721, 0.79317),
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
						["Angles"] = Angle(-21.645, -95.326, -30.628),
						["Model"] = "models/cotz/gamma/world/w_aps_bas.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-8.196, 5.472, 2.249),
						["UniqueID"] = "3208160780",
						["Bone"] = "pelvis",
						["Name"] = "aps_bas",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2873192050",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_aps_bas@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1969468432",
	},
},
}
