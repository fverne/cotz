ITEM.name = "TOZ-106"
ITEM.description = "TOZ-106, chambered for .410 buckshot."
ITEM.longdesc = "The TOZ-106 is a small, lightweight bolt-action shotgun produced and sold by Tulsky Oruzheiny Zavod. It features a metal stock that folds underneath the weapon in order to make it more compact, and a pistol grip. The rest of the stock is wooden. This shotgun was officially marketed as a hunting shotgun, but became popular among farmers, adventurers, travelers, campers, truck drivers and of course STALKERs, as a compact personal defense weapon. This version has been modified to fire .410 gauge buckshot."
ITEM.category = "GAMMA Weapons (.410 Bore)"

ITEM.model = "models/cotz/gamma/world/w_toz106_m1.mdl"

ITEM.price = 4000
ITEM.width = 4
ITEM.height = 1
ITEM.unloadedweight = 2.500
ITEM.bulletweight = 0.015

ITEM.previousAmmo = "20x70MM"
ITEM.class = "cw_cotz_gamma_toz106_m1"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(4.01323, -266.80245, 0.28707),
	ang = Angle(0, 90, 0),
	fov = 8.094,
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
						["Angles"] = Angle(6.329, -179.248, -178.796),
						["Model"] = "models/cotz/gamma/world/w_toz106_m1.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(8.802, -5.523, -4.122),
						["UniqueID"] = "4427203409",
						["Bone"] = "spine 2",
						["Name"] = "toz106_m1",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1545095983",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_toz106_m1@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2981009741",
	},
},
}
