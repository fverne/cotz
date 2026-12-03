ITEM.name = "M4"
ITEM.description = "M4, chambered for 5.56x45mm."
ITEM.longdesc = "The M4 Carbine descends from a family of firearms tracing its lineage back to the original AR-15 by ArmaLite. It is a gas operated, air cooled, selective fire rifle, sharing 80% of its parts with the M16 assault rifle, though it is notably shorter and lighter. It has been adopted by United States Special Operations Command (USSOCOM) and is the preferred weapon of the U.S. Army Special Forces and Navy SEALs."
ITEM.category = "GAMMA Weapons (5.56x45mm)"

ITEM.model = "models/cotz/gamma/world/w_m4.mdl"

ITEM.price = 31500
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 3.02
ITEM.bulletweight = 0.011333333

ITEM.class = "cw_cotz_gamma_m4"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(5.63196, -200.0247, 1.34402),
	ang = Angle(0, 90, 0),
	fov = 10.767,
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
						["Model"] = "models/cotz/gamma/world/w_m4.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(10.288, -4.997, -2.904),
						["UniqueID"] = "3511198565",
						["Bone"] = "spine 2",
						["Name"] = "m4",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3039914779",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_m4@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1804843385",
	},
},
}
