ITEM.name = "Remington 700 \"Deer Hunter\" [Kit]"
ITEM.description = "Remington 700 \"Deer Hunter\" [Kit], chambered for .338 Lapua."
ITEM.longdesc = "Often regarded as the number one bolt-action of all time, the Model 700 is a top choice for many military and law enforcement officers. With unequalled precision paired with unmatched build quality and reliability, it remains an industry leader to this day though its design is almost 6 decades old. This model has been modified for .338 Lapua Magnum."
ITEM.category = "GAMMA Weapons (.338 Lapua)"

ITEM.model = "models/cotz/gamma/world/w_remington700_lapua700.mdl"

ITEM.price = 36000
ITEM.width = 6
ITEM.height = 1
ITEM.unloadedweight = 3.950
ITEM.bulletweight = 0.017

ITEM.class = "cw_cotz_gamma_remington700_lapua700"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(5.74646, -179.79692, 2.86043),
	ang = Angle(0, 90, 0),
	fov = 11.212,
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
						["Model"] = "models/cotz/gamma/world/w_remington700_lapua700.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(10.232, -4.698, -1.39),
						["UniqueID"] = "2209568809",
						["Bone"] = "spine 2",
						["Name"] = "remington700_lapua700",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3753820247",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_remington700_lapua700@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "5065179701",
	},
},
}
