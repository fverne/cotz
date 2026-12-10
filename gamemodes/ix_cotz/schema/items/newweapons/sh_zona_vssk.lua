ITEM.name = "VSSK Vykhlop"
ITEM.description = "VSSK Vykhlop, chambered for 12.7x55mm."
ITEM.longdesc = "The VSSK is a Russian bullpup, straight-pull bolt-action sniper rifle chambered for the 12.7x55mm subsonic round. The weapon is also known by its other name, Vykhlop. It was developed in 2002 for special forces units of FSB."
ITEM.category = "ZONA Weapons (12.7x55mm)"

ITEM.model = "models/cotz/zona/vssk/w_vssk.mdl"

ITEM.price = 65000
ITEM.width = 6
ITEM.height = 2
ITEM.unloadedweight = 7.5
ITEM.bulletweight = 0.075

ITEM.class = "cw_cotz_zona_vssk"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(11.29768, -205.34227, 1.58592),
	ang = Angle(0, 90, 0),
	fov = 8.656,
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
						["Model"] = "models/cotz/zona/vssk/w_vssk.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(15.879, -3.681, -2.065),
						["UniqueID"] = "4191338605",
						["Bone"] = "spine 2",
						["Name"] = "vssk",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2376554515",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_vssk@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1073580657",
	},
},
}
