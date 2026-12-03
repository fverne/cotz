ITEM.name = "Skorpion vz.68"
ITEM.description = "Skorpion vz.68, chambered for 7.62x25mm."
ITEM.longdesc = "Originally chambered for .32 ACP (vz.61), it was developed for use with security forces and was adopted by the Czechoslovak Army in 1961 as a personal sidearm for lower-ranking army staff, vehicle drivers, armoured vehicle personnel and special forces. Although mass production of the model vz.68 never took place, a large number of pre-production vz.68 models made their way into the Zone."
ITEM.category = "GAMMA Weapons (7.62x25mm)"

ITEM.model = "models/cotz/gamma/world/w_vz61.mdl"

ITEM.price = 6200
ITEM.width = 3
ITEM.height = 1
ITEM.unloadedweight = 1.44
ITEM.bulletweight = 0.010625

ITEM.class = "cw_cotz_gamma_vz61"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(5.01607, -242.92094, 1.84332),
	ang = Angle(0, 90, 0),
	fov = 4.052,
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
						["Model"] = "models/cotz/gamma/world/w_vz61.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(9.623, -5.177, -2.472),
						["UniqueID"] = "4618312921",
						["Bone"] = "spine 2",
						["Name"] = "vz61",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1999320231",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_vz61@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2845372101",
	},
},
}
