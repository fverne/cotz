ITEM.name = "MP7"
ITEM.description = "MP7, chambered for 5.7x28mm."
ITEM.longdesc = "The magazine fits inside the grip, leaving a short nose beneath the upper rail."
ITEM.category = "GAMMA Weapons (5.7x28mm)"

ITEM.model = "models/cotz/gamma/world/w_mp7.mdl"

ITEM.price = 14500
ITEM.width = 2
ITEM.height = 2
ITEM.unloadedweight = 2.1
ITEM.bulletweight = 0.0045

ITEM.class = "cw_cotz_gamma_mp7"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(2.26258, -56.52129, 0.31396),
	ang = Angle(0, 90, 0),
	fov = 21.483,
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
						["Model"] = "models/cotz/gamma/world/w_mp7.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(7.047, -4.433, -4.312),
						["UniqueID"] = "2845250614",
						["Bone"] = "spine 2",
						["Name"] = "mp7",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3177315400",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_mp7@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4618208810",
	},
},
}
