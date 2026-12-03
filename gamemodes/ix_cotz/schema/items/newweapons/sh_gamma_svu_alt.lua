ITEM.name = "OTs-03 SVU (Alternate)"
ITEM.description = "OTs-03 SVU (Alternate), chambered for 7.62x54mmR."
ITEM.longdesc = "A rare, compact version of the SVD sniper rifle created for use by the airborne infantry but later employed mainly by the Russian Ministry of Internal Affairs. The main difference between it and the SVD is its compact size and thus improved handling, thanks to a bullpup configuration and shortened barrel."
ITEM.category = "GAMMA Weapons (7.62x54mmR)"

ITEM.model = "models/cotz/gamma/world/w_svu_alt.mdl"

ITEM.price = 76000
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 3.81
ITEM.bulletweight = 0.022

ITEM.class = "cw_cotz_gamma_svu_alt"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(0.84447, -214.10179, 1.99486),
	ang = Angle(0, 90, 0),
	fov = 10.270,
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
						["Model"] = "models/cotz/gamma/world/w_svu_alt.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(5.456, -4.798, -2.79),
						["UniqueID"] = "1929150884",
						["Bone"] = "spine 2",
						["Name"] = "svu_alt",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4680161754",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_svu_alt@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3369028536",
	},
},
}
