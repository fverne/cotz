ITEM.name = "Benelli M3 Super90 Black"
ITEM.description = "Benelli M3 Super90 Black, chambered for 12 Gauge."
ITEM.longdesc = "Benelli M3 Black guns stand out for their exclusive dual action, which combines the Benelli inertia system with pump action. These guns are designed for special applications, hunting and practice shooting. They can accept the widest range of cartridges. This model features an alloy steel barrel with internal chrome plating and external bluing.\nIt features a 7 shell tubular magazine."
ITEM.category = "ZONA Weapons (12 Gauge)"

ITEM.model = "models/cotz/zona/m3super90blk/w_m3super90blk.mdl"

ITEM.price = 8000
ITEM.width = 4
ITEM.height = 1
ITEM.unloadedweight = 3.2
ITEM.bulletweight = 0.045

ITEM.class = "cw_cotz_zona_m3super90blk"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(3.82995, -205.15405, -0.45913),
	ang = Angle(0, 90, 0),
	fov = 12.822,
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
						["Model"] = "models/cotz/zona/m3super90blk/w_m3super90blk.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(8.685, -4.006, -4.916),
						["UniqueID"] = "4431985245",
						["Bone"] = "spine 2",
						["Name"] = "m3super90blk",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1548702243",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_m3super90blk@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2994049089",
	},
},
}
