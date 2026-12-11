ITEM.name = "Remington 700"
ITEM.description = "Remington 700, chambered for 7.62x51mm."
ITEM.longdesc = "Often regarded as the number one bolt-action of all time, the Model 700 is a top choice for many military and law enforcement officers. With unequalled precision paired with unmatched build quality and reliability, it remains an industry leader to this day though its design is almost 6 decades old."
ITEM.category = "GAMMA Weapons (7.62x51mm)"

ITEM.model = "models/cotz/gamma/world/w_remington700.mdl"

ITEM.price = 36000
ITEM.width = 6
ITEM.height = 1
ITEM.unloadedweight = 3.96
ITEM.bulletweight = 0.025333333

ITEM.class = "cw_cotz_gamma_remington700"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(9.41315, -235.01593, 2.43337),
	ang = Angle(0, 90, 0),
	fov = 11.311,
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
						["Model"] = "models/cotz/gamma/world/w_remington700.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(13.926, -4.983, -1.403),
						["UniqueID"] = "4079705948",
						["Bone"] = "spine 2",
						["Name"] = "remington700",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2537994018",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_remington700@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1231056192",
	},
},
}
