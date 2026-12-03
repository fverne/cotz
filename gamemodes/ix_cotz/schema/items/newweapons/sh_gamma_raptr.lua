ITEM.name = "RAPTR"
ITEM.description = "RAPTR, chambered for .410 buckshot."
ITEM.longdesc = "An automatic mag-fed shotgun born in and tailored to the specific needs of the Zone. Its high rate of fire, large magazine and unparalleled ergonomics have granted it the nickname \"Bloodsucker Killer\". It is considered as one of the finest 12x70mm weapons available in the Zone."
ITEM.category = "GAMMA Weapons (.410 Bore)"

ITEM.model = "models/cotz/gamma/world/w_raptr.mdl"

ITEM.price = 28400
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 4.3
ITEM.bulletweight = 0.015

ITEM.previousAmmo = "20x70MM"
ITEM.class = "cw_cotz_gamma_raptr"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(5.0407, -329.39806, 2.65628),
	ang = Angle(0, 90, 0),
	fov = 7.509,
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
						["Model"] = "models/cotz/gamma/world/w_raptr.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(9.566, -5.966, -1.644),
						["UniqueID"] = "4085933066",
						["Bone"] = "spine 2",
						["Name"] = "raptr",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2540678260",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_raptr@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1230337558",
	},
},
}
