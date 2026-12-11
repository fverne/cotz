ITEM.name = "USP45"
ITEM.description = "USP45, chambered for .45 ACP."
ITEM.longdesc = "Originally designed for the American market, the United States law enforcement and military provided much of the design criteria for the USP. Used by many police and special forces units worldwide, the Universal Self-Loading Pistol is known as an accurate and reliable handgun able to withstand extreme punishment and adverse conditions."
ITEM.category = "ZONA Weapons (.45 ACP)"

ITEM.model = "models/cotz/zona/usp/w_usp.mdl"

ITEM.price = 7400
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 0.88
ITEM.bulletweight = 0.02071

ITEM.class = "cw_cotz_zona_usp"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(2.23589, -204.79039, -0.22048),
	ang = Angle(0, 90, 0),
	fov = 3.219,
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
						["Model"] = "models/cotz/zona/usp/w_usp.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-6.771, 5.735, 2.472),
						["UniqueID"] = "2267254972",
						["Bone"] = "pelvis",
						["Name"] = "usp",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3813574850",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_usp@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "5057854112",
	},
},
}
