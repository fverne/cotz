ITEM.name = "MP7 (9x19mm)"
ITEM.description = "HK MP7A1, chambered for 9x19MM."
ITEM.longdesc = "The HK MP7 submachine gun is extremely compact, lightweight, can be used in very confined spaces, and is practically recoil-free. It can be carried continuously, making it the ideal personal weapon for the soldier of today. Those who carry it will be suitably armed for the broadest range of operations. Manufactured by Heckler & Koch."
ITEM.category = "ZONA Weapons (9x19mm)"

ITEM.model = "models/cotz/gamma/world/w_mp7.mdl"

ITEM.price = 9600
ITEM.width = 3
ITEM.height = 2
ITEM.unloadedweight = 2.1
ITEM.bulletweight = 0.012

ITEM.class = "cw_cotz_zona_eft_mp7"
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
				["Arguments"] = "cw_cotz_zona_eft_mp7@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4618208810",
	},
},
}
