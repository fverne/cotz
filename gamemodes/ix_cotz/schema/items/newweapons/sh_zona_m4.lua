ITEM.name = "M4A1 RAS"
ITEM.description = "M4A1 RAS, chambered for 5.56x45MM."
ITEM.longdesc = "The M4 Carbine descends from a family of firearms tracing its lineage back to the original AR-15 by ArmaLite. It is a gas operated, air cooled, selective fire rifle, sharing 80% of its parts with the M16 assault rifle, though it is notably shorter and lighter. It has been adopted by United States Special Operations Command (USSOCOM) and is the preferred weapon of the U.S. Army Special Forces and Navy SEALs."
ITEM.category = "ZONA Weapons (5.56x45mm)"

ITEM.model = "models/cotz/zona/m4/w_m4.mdl"

ITEM.price = 31500
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 2.8
ITEM.bulletweight = 0.01133

ITEM.class = "cw_cotz_zona_m4"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(14.62602, -206.74062, -3.54232),
	ang = Angle(0, 90, 0),
	fov = 10.910,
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
						["Angles"] = Angle(6.327, -179.251, -178.795),
						["Model"] = "models/cotz/zona/m4/w_m4.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(19.738, -2.34, -6.824),
						["UniqueID"] = "4036345730",
						["Bone"] = "spine 2",
						["Name"] = "m4",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2489079804",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_m4@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1246399902",
	},
},
}
