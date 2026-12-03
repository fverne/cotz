ITEM.name = "MP-412 Rex"
ITEM.description = "MP-412 Rex, chambered for .357 Magnum."
ITEM.longdesc = "A Russian .357 double-action revolver most notable for its unique break-action chamber and automatic ejector. Though it was designed for export (REvolver for eXport), it never was put into full production due to lack of a market and restrictive gun import laws in the United States."
ITEM.category = "GAMMA Weapons (.357 Magnum)"

ITEM.model = "models/cotz/gamma/world/w_mp412.mdl"

ITEM.price = 9500
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 0.9
ITEM.bulletweight = 0.016153846

ITEM.class = "cw_cotz_gamma_mp412"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(2.99477, -225.97188, 0.8849),
	ang = Angle(0, 90, 0),
	fov = 3.007,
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
						["Model"] = "models/cotz/gamma/world/w_mp412.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-7.977, 6.355, 1.691),
						["UniqueID"] = "4833965354",
						["Bone"] = "pelvis",
						["Name"] = "mp412",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1146723668",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_mp412@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2590730038",
	},
},
}
