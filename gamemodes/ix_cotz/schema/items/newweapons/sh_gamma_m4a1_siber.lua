ITEM.name = "M4A1 (M4A1 SIBER)"
ITEM.description = "M4A1 (M4A1 SIBER), chambered for 5.56x45mm."
ITEM.longdesc = "The M4 Carbine descends from a family of firearms tracing its lineage back to the original AR-15 by ArmaLite. It is a gas operated, air cooled, selective fire rifle, sharing 80% of its parts with the M16 assault rifle, though it is notably shorter and lighter. It has been adopted by United States Special Operations Command (USSOCOM) and is the preferred weapon of the U.S. Army Special Forces and Navy SEALs. The A1 variant strengthened the barrel and replaced the burst-fire fire select with a fully automatic option."
ITEM.category = "GAMMA Weapons (5.56x45mm)"

ITEM.model = "models/cotz/gamma/world/m4a1_siber.mdl"

ITEM.price = 23100
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 2.600
ITEM.bulletweight = 0.011333333

ITEM.class = "cw_cotz_gamma_m4a1_siber"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(5.10944, -220.9425, 1.45898),
	ang = Angle(0, 90, 0),
	fov = 9.976,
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
						["Angles"] = Angle(4.247, -179.51, -179.139),
						["Model"] = "models/cotz/gamma/world/m4a1_siber.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(9.815, -4.908, -2.556),
						["UniqueID"] = "1598683681",
						["Bone"] = "spine 2",
						["Name"] = "hk416",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4482601567",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_m4a1_siber@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3583299645",
	},
},
}
