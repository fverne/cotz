ITEM.name = "Mk 14 EBR"
ITEM.description = "Mk 14 EBR, chambered for 7.62x51mm."
ITEM.longdesc = "The Mk 14 Enhanced Battle Rifle is an American military selective-fire battle rifle and a designated marksman rifle originally built for USSOCOM. Known for it's incredible long range accuracy, modularity and controllable recoil, the EBR is a favorite among many."
ITEM.category = "GAMMA Weapons (7.62x51mm)"

ITEM.model = "models/cotz/gamma/world/w_mk14.mdl"

ITEM.price = 34250
ITEM.width = 6
ITEM.height = 2
ITEM.unloadedweight = 5.10
ITEM.bulletweight = 0.025333333

ITEM.class = "cw_cotz_gamma_mk14"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(11.10366, -222.95126, 0.83379),
	ang = Angle(0, 90, 0),
	fov = 12.619,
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
						["Model"] = "models/cotz/gamma/world/w_mk14.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(15.785, -5.124, -2.803),
						["UniqueID"] = "4953334346",
						["Bone"] = "spine 2",
						["Name"] = "mk14",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1127426612",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_mk14@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2375088214",
	},
},
}
