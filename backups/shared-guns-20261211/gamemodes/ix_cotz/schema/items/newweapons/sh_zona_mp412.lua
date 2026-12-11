ITEM.name = "MP-412 Rex"
ITEM.description = "MP-412 Rex, chambered for .357 Magnum."
ITEM.longdesc = "A Russian .357 double-action revolver most notable for its unique break-action chamber and automatic ejector. Though it was designed for export (REvolver for eXport), it never was put into full production due to lack of a market and restrictive gun import laws in the United States."
ITEM.category = "ZONA Weapons (.357 Magnum)"

ITEM.model = "models/cotz/zona/mp412/w_mp412.mdl"

ITEM.price = 9500
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 0.9
ITEM.bulletweight = 0.01615

ITEM.class = "cw_cotz_zona_mp412"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(23.68811, -208.80839, 2.28565),
	ang = Angle(0, 90, 0),
	fov = 3.329,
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
						["Model"] = "models/cotz/zona/mp412/w_mp412.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-2.892, 23.842, -9.349),
						["UniqueID"] = "3216084183",
						["Bone"] = "pelvis",
						["Name"] = "mp412",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2747827369",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_mp412@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2044640971",
	},
},
}
