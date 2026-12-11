ITEM.name = "Beretta M9A3 (BLACK)"
ITEM.description = "Beretta M9A3 (BLACK), chambered for 9x19MM."
ITEM.longdesc = "The Beretta M9A3 is the newest addition to the M9 series of pistols. It was designed for military and police forces, as well as for sport and a home defence use. The main features of the A3 generation are a more ergonomic and durable FDE coating."
ITEM.category = "ZONA Weapons (9x19mm)"

ITEM.model = "models/cotz/zona/eft_m9a3_black/w_eft_m9a3_black.mdl"

ITEM.price = 7400
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 2.25
ITEM.bulletweight = 0.012

ITEM.class = "cw_cotz_zona_eft_m9a3_black"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(1.54173, -205.00323, -0.1879),
	ang = Angle(0, 90, 0),
	fov = 2.572,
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
						["Model"] = "models/cotz/zona/eft_m9a3_black/w_eft_m9a3_black.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-6.669, 5.026, 2.601),
						["UniqueID"] = "1438622775",
						["Bone"] = "pelvis",
						["Name"] = "eft_m9a3_black",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "5129268297",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_eft_m9a3_black@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3691820587",
	},
},
}
