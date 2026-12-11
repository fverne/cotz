ITEM.name = "OTs-33 \"Pernach\" (9x19mm)"
ITEM.description = "OTs-33 \"Pernach\" converted to fire 9x19mm ammunition."
ITEM.longdesc = "The conversion takes 9x19mm ammunition. Check the chambering before loading rounds intended for a standard OTs-33 \"Pernach\"."
ITEM.category = "GAMMA Weapons (9x19mm)"

ITEM.model = "models/cotz/gamma/world/w_oc33.mdl"

ITEM.price = 8500
ITEM.width = 2
ITEM.height = 2
ITEM.unloadedweight = 1.21
ITEM.bulletweight = 0.012

ITEM.class = "cw_cotz_gamma_oc33_9x19"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(2.94516, -250.94361, -0.49341),
	ang = Angle(0, 90, 0),
	fov = 2.927,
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
						["Angles"] = Angle(-16.447, -95.444, -31.473),
						["Model"] = "models/cotz/gamma/world/w_oc33.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-7.654, 6.588, 2.832),
						["UniqueID"] = "2534272159",
						["Bone"] = "pelvis",
						["Name"] = "oc33",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "808305587",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_oc33_9x19@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1146457846",
	},
},
}
