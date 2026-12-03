ITEM.name = "M16A4"
ITEM.description = "M16A4, chambered for 5.56x45mm."
ITEM.longdesc = "The M16 is the U.S. military designation for a family of rifles derived from the ArmaLite AR-15 that have been the primary infantry rifle of the United States military since the 1960s. It is a lightweight, air cooled, gas operated, assault rifle with a rotating bolt. The A4 variant is the fourth generation in the M16 series and comes with a removable carrying handle and Picatinny rail for mounting optics and other devices."
ITEM.category = "GAMMA Weapons (5.56x45mm)"

ITEM.model = "models/cotz/gamma/world/w_m16.mdl"

ITEM.price = 22500
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 3.09
ITEM.bulletweight = 0.011333333

ITEM.class = "cw_cotz_gamma_m16"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(8.36847, -247.90488, 1.88665),
	ang = Angle(0, 90, 0),
	fov = 10.664,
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
						["Model"] = "models/cotz/gamma/world/w_m16.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(12.952, -5.328, -2.055),
						["UniqueID"] = "1784106481",
						["Bone"] = "spine 2",
						["Name"] = "m16",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4263691663",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_m16@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3498344429",
	},
},
}
