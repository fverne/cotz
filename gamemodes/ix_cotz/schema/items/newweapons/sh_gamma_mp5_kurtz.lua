ITEM.name = "MP5K"
ITEM.description = "MP5K, chambered for 9x19mm."
ITEM.longdesc = "A shorter version of the German MP5 submachinegun, mostly identical to the original. It lacks the stock and thus suffers from higher recoil.\nHowever, the gun is very compact and can be easily hidden under most jackets, making it a formidable backup solution.\nThe shorter design means that the bolt is lighter, leading to a higher rate of fire."
ITEM.category = "GAMMA Weapons (9x19mm)"

ITEM.model = "models/cotz/gamma/world/w_mp5_kurtz.mdl"

ITEM.price = 9500
ITEM.width = 2
ITEM.height = 2
ITEM.unloadedweight = 2.7
ITEM.bulletweight = 0.012

ITEM.class = "cw_cotz_gamma_mp5_kurtz"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(0.77168, -264.26607, 1.3459),
	ang = Angle(0, 90, 0),
	fov = 3.723,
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
						["Model"] = "models/cotz/gamma/world/w_mp5_kurtz.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(8.77, -5.721, -2.612),
						["UniqueID"] = "4988425431",
						["Bone"] = "spine 2",
						["Name"] = "mp5_kurtz",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1025293481",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_mp5_kurtz@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2475329227",
	},
},
}
