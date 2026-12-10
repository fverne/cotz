ITEM.name = "Jorgensen Rifle"
ITEM.description = "Jorgensen Rifle, chambered for 7.62x51MM."
ITEM.longdesc = "The Swedish KragвЂ“JГёrgensen rifle, adopted in 1894, is a unique bolt-action rifle known for its innovative side-loading magazine and smooth action. Developed by Ole Herman Johannes Krag and Erik JГёrgensen, the rifle was used primarily by Swedish forces through the early 20th century. It fired a 6.5x55mm cartridge, which was relatively advanced for the time, providing excellent accuracy and manageable recoil. The side-mounted magazine allowed soldiers to top off rounds without opening the bolt, a feature that gave it a distinctive edge in prolonged engagements. Though eventually phased out in favor of more modern rifles, the Swedish Krag remains celebrated for its craftsmanship and historic significance."
ITEM.category = "ZONA Weapons (7.62x51mm)"

ITEM.model = "models/cotz/zona/kragjorg_j/w_kragjorg_j.mdl"

ITEM.price = 36000
ITEM.width = 6
ITEM.height = 1
ITEM.unloadedweight = 3.7
ITEM.bulletweight = 0.02533

ITEM.class = "cw_cotz_zona_kragjorg_j"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(7.58539, -206.08722, -1.8336),
	ang = Angle(0, 90, 0),
	fov = 15.311,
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
						["Model"] = "models/cotz/zona/kragjorg_j/w_kragjorg_j.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(12.559, -3.051, -5.888),
						["UniqueID"] = "3700208857",
						["Bone"] = "spine 2",
						["Name"] = "kragjorg_j",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2288344231",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_kragjorg_j@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1447012037",
	},
},
}
