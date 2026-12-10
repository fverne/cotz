ITEM.name = "Fort-17"
ITEM.description = "Fort-17, chambered for 9x18MM."
ITEM.longdesc = "The Fort-17 carries over the Fort-12's layout in a lighter frame. The backstrap can be removed to adjust the grip."
ITEM.category = "ZONA Weapons (9x18mm)"

ITEM.model = "models/cotz/zona/fort17/w_fort17.mdl"

ITEM.price = 1500
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 0.68
ITEM.bulletweight = 0.01

ITEM.class = "cw_cotz_zona_fort17"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(2.39984, -204.54371, -0.22398),
	ang = Angle(0, 90, 0),
	fov = 3.193,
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
						["Model"] = "models/cotz/zona/fort17/w_fort17.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-6.962, 5.953, 2.531),
						["UniqueID"] = "1552029653",
						["Bone"] = "pelvis",
						["Name"] = "fort17",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4436983723",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_fort17@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3595388361",
	},
},
}
