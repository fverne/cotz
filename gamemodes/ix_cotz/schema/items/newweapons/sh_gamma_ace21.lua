ITEM.name = "Galil ACE-52"
ITEM.description = "Galil ACE-52, chambered for 7.62x51mm."
ITEM.longdesc = "The Galil \"ACE\" series is based upon the original design of the IMI Galil, but with a modern design increasing accuracy and lowering weight while maintaining ergonomics, ease of maintenance and reliability under battle conditions. It has since been adopted as a standard service rifle in multiple countries, such as the Chilean Army and People's Army of Vietnam."
ITEM.category = "GAMMA Weapons (7.62x51mm)"

ITEM.model = "models/cotz/gamma/world/w_ace21.mdl"

ITEM.price = 24500
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 3.6
ITEM.bulletweight = 0.025333333

ITEM.class = "cw_cotz_gamma_ace21"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(6.3032, -333.26479, 1.48479),
	ang = Angle(0, 90, 0),
	fov = 8.419,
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
						["Angles"] = Angle(6.329, -179.248, -178.796),
						["Model"] = "models/cotz/gamma/world/w_ace21.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(10.948, -5.774, -2.673),
						["UniqueID"] = "5165487437",
						["Bone"] = "spine 2",
						["Name"] = "ace21",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1343094067",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_ace21@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2109228881",
	},
},
}
