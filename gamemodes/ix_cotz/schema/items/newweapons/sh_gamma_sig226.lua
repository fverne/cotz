ITEM.name = "SIG P226R (SIG226)"
ITEM.description = "SIG P226R (SIG226), chambered for 9x19mm."
ITEM.longdesc = "The P226 set the standard by which all other combat handguns are measured. Serving alongside the U.S. Navy SEALs for decades and seeing action around the globe, its accuracy and reliability have earned its reputation as the premiere combat pistol."
ITEM.category = "GAMMA Weapons (9x19mm)"

ITEM.model = "models/cotz/gamma/world/w_sig226.mdl"

ITEM.price = 1200
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 0.802
ITEM.bulletweight = 0.012

ITEM.class = "cw_cotz_gamma_sig226"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(2.52127, -271.57091, 0.74697),
	ang = Angle(0, 90, 0),
	fov = 2.187,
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
						["Angles"] = Angle(-21.645, -95.326, -30.628),
						["Model"] = "models/cotz/gamma/world/w_sig226.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-8.234, 6.046, 2.14),
						["UniqueID"] = "4681696964",
						["Bone"] = "pelvis",
						["Name"] = "sig226",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1927548602",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_sig226@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2629948632",
	},
},
}
