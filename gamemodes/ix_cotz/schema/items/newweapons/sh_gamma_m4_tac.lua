ITEM.name = "M4A1 \"Protector\""
ITEM.description = "M4A1 \"Protector\", chambered for 5.56x45mm."
ITEM.longdesc = "The M4 Carbine descends from a family of firearms tracing its lineage back to the original AR-15 by ArmaLite. It is a gas operated, air cooled, selective fire rifle, sharing 80% of its parts with the M16 assault rifle, though it is notably shorter and lighter. It has been adopted by United States Special Operations Command (USSOCOM) and is the preferred weapon of the U.S. Army Special Forces and Navy SEALs. The A1 variant strengthened the barrel and replaced the burst-fire fire select with a fully automatic option. This model has been extensively modified, including but not limited to a vertical foregrip extended magazine and multi-point Picatinny rail. It's performance is exceptional."
ITEM.category = "GAMMA Weapons (5.56x45mm)"

ITEM.model = "models/cotz/gamma/world/w_m4_tac.mdl"

ITEM.price = 31500
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 3.00
ITEM.bulletweight = 0.011333333

ITEM.class = "cw_cotz_gamma_m4_tac"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(4.79741, -139.82374, 0.21603),
	ang = Angle(0, 90, 0),
	fov = 12.069,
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
						["Model"] = "models/cotz/gamma/world/w_m4_tac.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(9.593, -5.857, -4.099),
						["UniqueID"] = "5053342321",
						["Bone"] = "spine 2",
						["Name"] = "m4_tac",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1497180687",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_m4_tac@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2271672429",
	},
},
}
