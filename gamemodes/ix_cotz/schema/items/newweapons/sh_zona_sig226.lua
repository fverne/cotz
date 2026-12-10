ITEM.name = "Sig Sauer P226R"
ITEM.description = "Sig Sauer P226R, chambered for 9x19MM."
ITEM.longdesc = "The SIG Sauer P226R is a full-sized, service-type pistol made by SIG Sauer, a standard service weapon of Navy SEALs. Chambered for the 9x19mm Parabellum, features a Picatinny rail mount on the underside of a frame."
ITEM.category = "ZONA Weapons (9x19mm)"

ITEM.model = "models/cotz/zona/sig226/w_sig226.mdl"

ITEM.price = 4800
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 0.802
ITEM.bulletweight = 0.012

ITEM.class = "cw_cotz_zona_sig226"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(1.4075, -204.73973, -0.47818),
	ang = Angle(0, 90, 0),
	fov = 3.234,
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
						["Model"] = "models/cotz/zona/sig226/w_sig226.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-6.746, 5.051, 3.007),
						["UniqueID"] = "1404627724",
						["Bone"] = "pelvis",
						["Name"] = "sig226",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "5096088434",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_sig226@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3722830096",
	},
},
}
