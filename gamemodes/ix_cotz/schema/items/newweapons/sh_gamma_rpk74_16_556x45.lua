ITEM.name = "RPK-16 LMG (5.56x45mm)"
ITEM.description = "RPK-16 LMG converted to fire 5.56x45mm ammunition."
ITEM.longdesc = "The conversion takes 5.56x45mm ammunition. Check the chambering before loading rounds intended for a standard RPK-16 LMG."
ITEM.category = "GAMMA Weapons (5.56x45mm)"

ITEM.model = "models/cotz/gamma/world/w_rpk74_16.mdl"

ITEM.price = 37500
ITEM.width = 6
ITEM.height = 2
ITEM.unloadedweight = 4.022
ITEM.bulletweight = 0.011333333

ITEM.class = "cw_cotz_gamma_rpk74_16_556x45"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(5.64263, -204.37865, 0.39839),
	ang = Angle(0, 90, 0),
	fov = 10.358,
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
						["Angles"] = Angle(4.247, -179.51, -179.139),
						["Model"] = "models/cotz/gamma/world/w_rpk74_16.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(10.425, -4.796, -3.576),
						["UniqueID"] = "1049559542",
						["Bone"] = "spine 2",
						["Name"] = "rpk74_16",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1628663284",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_rpk74_16_556x45@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3481688508",
	},
},
}
