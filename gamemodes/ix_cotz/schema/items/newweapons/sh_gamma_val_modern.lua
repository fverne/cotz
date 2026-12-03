ITEM.name = "AS Val (Modern)"
ITEM.description = "AS Val (Modern), chambered for 9x39mm."
ITEM.longdesc = "Engineered for Soviet special operations units, the AS Val is a gas operated, integrally suppressed weapon that was set to supersede the AK-47 and AKM rifles. It is easily disassembled and concealed, lightweight and comfortable to fire with the suppressor reducing bullet velocity to below subsonic levels. Today, the AS VAL sees widespread use among Russian special forces."
ITEM.category = "GAMMA Weapons (9x39mm)"

ITEM.model = "models/cotz/gamma/world/val_modern.mdl"

ITEM.price = 39500
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 2.5
ITEM.bulletweight = 0.026428571

ITEM.class = "cw_cotz_gamma_val_modern"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(4.96751, -184.23176, 0.32964),
	ang = Angle(0, 90, 0),
	fov = 10.699,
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
						["Model"] = "models/cotz/gamma/world/val_modern.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(9.756, -4.677, -3.696),
						["UniqueID"] = "3059603816",
						["Bone"] = "spine 2",
						["Name"] = "val_modern",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3532865814",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_val_modern@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4231070580",
	},
},
}
