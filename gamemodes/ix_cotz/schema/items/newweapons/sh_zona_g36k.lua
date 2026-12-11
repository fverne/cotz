ITEM.name = "G36K"
ITEM.description = "G36K, chambered for 5.56x45MM."
ITEM.longdesc = "A shortened variant of the G-36 rifle with a shorter barrel, fitted with an open type flash suppressor, a shorter forend and a bottom rail that can be used to attach tactical accessories, such as a UTL flashlight. The rifle's barrel lacks the ability to launch rifle grenades and will not support a bayonet. G36K in service with German special forces are issued with a 100 round C-Mag drum. There are two variants of the G-36K, first has 3x scope with carry handle attached to the top and the second is fitted with iron sights and rail."
ITEM.category = "ZONA Weapons (5.56x45mm)"

ITEM.model = "models/cotz/gamma/world/w_g36k_rwap.mdl"

ITEM.price = 17000
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 3.3
ITEM.bulletweight = 0.01133

ITEM.class = "cw_cotz_gamma_g36k_rwap"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(5.03386, -203.87861, 2.31273),
	ang = Angle(0, 90, 0),
	fov = 10.463,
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
						["Model"] = "models/cotz/gamma/world/w_g36k_rwap.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(9.589, -5.211, -2.002),
						["UniqueID"] = "4384070965",
						["Bone"] = "spine 2",
						["Name"] = "g36k",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1630172491",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_g36k_rwap@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2944184105",
	},
},
}
