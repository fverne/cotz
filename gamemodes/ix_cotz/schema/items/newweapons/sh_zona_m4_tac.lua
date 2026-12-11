ITEM.name = "M4 Tactical"
ITEM.description = "M4 Tactical, chambered for 5.56x45MM."
ITEM.longdesc = "The M4 Carbine descends from a family of firearms tracing its lineage back to the original AR-15 by ArmaLite. It is a gas operated, air cooled, selective fire rifle, sharing 80% of its parts with the M16 assault rifle, though it is notably shorter and lighter. It has been adopted by United States Special Operations Command (USSOCOM) and is the preferred weapon of the U.S. Army Special Forces and Navy SEALs. The A1 variant strengthened the barrel and replaced the burst-fire fire select with a fully automatic option. This model has been extensively modified, including but not limited to a vertical foregrip extended magazine and multi-point Picatinny rail. It's performance is exceptional."
ITEM.category = "ZONA Weapons (5.56x45mm)"

ITEM.model = "models/cotz/zona/m4_tac/w_m4_tac.mdl"

ITEM.price = 31500
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 3
ITEM.bulletweight = 0.01133

ITEM.class = "cw_cotz_zona_m4_tac"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(10.31762, -206.62368, -5.62773),
	ang = Angle(0, 90, 0),
	fov = 10.225,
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
						["Model"] = "models/cotz/zona/m4_tac/w_m4_tac.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(15.598, -2.538, -8.557),
						["UniqueID"] = "1854918585",
						["Bone"] = "spine 2",
						["Name"] = "m4_tac",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4738074567",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_m4_tac@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3292200357",
	},
},
}
