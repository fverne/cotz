ITEM.name = "Remington 700 \"Archangel\""
ITEM.description = "Remington 700 \"Archangel\", chambered for 7.62x51mm."
ITEM.longdesc = "Often regarded as the number one bolt-action of all time, the Model 700 is a top choice for many military and law enforcement officers. With unequalled precision paired with unmatched build quality and reliability, it remains an industry leader to this day though its design is almost 6 decades old. This model has been extensively modified."
ITEM.category = "GAMMA Weapons (7.62x51mm)"

ITEM.model = "models/cotz/gamma/world/w_remington700_archangel.mdl"

ITEM.price = 36000
ITEM.width = 6
ITEM.height = 1
ITEM.unloadedweight = 3.850
ITEM.bulletweight = 0.025333333

ITEM.class = "cw_cotz_gamma_remington700_archangel"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(6.80854, -204.21761, 2.58249),
	ang = Angle(0, 90, 0),
	fov = 10.681,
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
						["Model"] = "models/cotz/gamma/world/w_remington700_archangel.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(11.32, -4.844, -1.546),
						["UniqueID"] = "3904404642",
						["Bone"] = "spine 2",
						["Name"] = "remington700_archangel",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2093061340",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_remington700_archangel@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1390628542",
	},
},
}
